use nativeapi::clipboard::{Clipboard, ClipboardData};
use nativeapi::preferences::Preferences;
use nativeapi::shortcut::{Shortcut, ShortcutOptions, ShortcutScope};
use nativeapi::shortcut_manager::ShortcutManager;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::Arc;
use std::time::{SystemTime, UNIX_EPOCH};

fn assert_send_sync<T: Send + Sync + 'static>() {}

#[test]
fn callbacks_require_send_and_sync() {
    // C10 regression: callbacks stored in ShortcutOptions / listeners must be
    // Send + Sync + 'static so safe Rust cannot pass non-Send types across FFI.
    let counter = Arc::new(AtomicUsize::new(0));
    let cb: Arc<dyn Fn() + Send + Sync> = {
        let counter = Arc::clone(&counter);
        Arc::new(move || {
            counter.fetch_add(1, Ordering::SeqCst);
        })
    };
    assert_send_sync::<Arc<dyn Fn() + Send + Sync>>();

    let options = ShortcutOptions {
        accelerator: Some("Ctrl+F19".to_owned()),
        callback: Some(cb),
        description: Some("send-sync-check".to_owned()),
        scope: ShortcutScope::Application,
        enabled: true,
    };
    let shortcut = Shortcut::with_id_and_options(301, &options).expect("create shortcut");
    shortcut.invoke();
    assert_eq!(counter.load(Ordering::SeqCst), 1);

    let listener_id = ShortcutManager::add_listener(|_event| {});
    if listener_id != 0 {
        let _ = ShortcutManager::remove_listener(listener_id);
    }
}

#[test]
fn shortcut_callback_panic_is_contained_across_ffi() {
    // C10 regression: a panic inside a Rust callback invoked from C must be
    // caught by catch_unwind rather than unwinding across extern "C" and aborting.
    let shortcut = Shortcut::with_id_and_accelerator_and_callback(302, "Ctrl+F19", || {
        panic!("intentional panic inside FFI callback");
    })
    .expect("create panicking shortcut");

    shortcut.invoke();

    // After catching the panic, replacing the callback and invoking still works.
    let ran = Arc::new(AtomicUsize::new(0));
    let ran_clone = Arc::clone(&ran);
    shortcut.set_callback(move || {
        ran_clone.fetch_add(1, Ordering::SeqCst);
    });
    shortcut.invoke();
    assert_eq!(ran.load(Ordering::SeqCst), 1);
}

#[test]
fn clipboard_rejects_nul_including_rtf() {
    assert!(!Clipboard::write_text("a\0b"));
    assert!(!Clipboard::write_html("a\0b"));
    assert!(!Clipboard::write_rtf("{\\rtf1 a\0b}"));
    assert!(!Clipboard::write(&ClipboardData {
        text: None,
        html: None,
        rtf: Some("{\\rtf1 \0}".to_owned()),
        image: None,
        file_paths: Vec::new(),
        is_concealed: false,
        is_local_only: false,
    }));
    assert!(!Clipboard::write(&ClipboardData {
        text: Some("\0".to_owned()),
        html: None,
        rtf: None,
        image: None,
        file_paths: Vec::new(),
        is_concealed: false,
        is_local_only: false,
    }));
    assert!(!Clipboard::write_file_paths(&["/tmp/a\0b".to_owned()]));
}

#[test]
fn empty_strings_and_stale_handle_safety() {
    let scope = format!(
        "nativeapi-rust-invariants-{}-{}",
        std::process::id(),
        SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap()
            .as_nanos()
    );
    let prefs = Preferences::with_scope(&scope).expect("create preferences");
    assert_eq!(prefs.scope().as_deref(), Some(scope.as_str()));
    // Exercise set/get when the host environment permits HKCU/file storage.
    if prefs.set("empty", "") {
        assert!(prefs.contains("empty"));
        assert_ne!(prefs.get("empty", "fallback").as_deref(), Some("fallback"));
        assert!(prefs.clear());
    }

    // Dropping releases the handle; subsequent retain returns 0 and extra free is a safe no-op.
    let raw = prefs.as_raw();
    assert_ne!(raw, 0);
    drop(prefs);
    unsafe {
        assert_eq!(cnativeapi::native_handle_retain(raw), 0);
        cnativeapi::native_preferences_free(raw);
        assert!(Shortcut::from_raw(0).is_none());
    }

    // Verify Shortcut metadata round-trip and handle drop safety.
    let options = ShortcutOptions {
        accelerator: Some("Ctrl+F19".to_owned()),
        callback: None,
        description: Some("initial".to_owned()),
        scope: ShortcutScope::Application,
        enabled: true,
    };
    let shortcut = Shortcut::with_id_and_options(303, &options).expect("create shortcut");
    assert_eq!(shortcut.description().as_deref(), Some("initial"));
    shortcut.set_description("updated");
    assert_eq!(shortcut.description().as_deref(), Some("updated"));
    let shortcut_raw = shortcut.as_raw();
    assert_ne!(shortcut_raw, 0);
    drop(shortcut);
    unsafe {
        assert_eq!(cnativeapi::native_handle_retain(shortcut_raw), 0);
        cnativeapi::native_shortcut_free(shortcut_raw);
    }
}

#[test]
fn native_bytes_abi_handles_embedded_nul_and_empty() {
    let payload: [u8; 6] = [0x00, 0x01, 0x00, 0xFF, 0x42, 0x00];
    let view = cnativeapi::native_bytes_view_t {
        data: payload.as_ptr(),
        length: payload.len(),
    };
    let copied = unsafe { std::slice::from_raw_parts(view.data, view.length).to_vec() };
    assert_eq!(copied, payload);

    let empty = cnativeapi::native_bytes_t::default();
    assert!(empty.data.is_null());
    assert_eq!(empty.length, 0);
    unsafe {
        cnativeapi::free_native_bytes(empty);
    }
}
