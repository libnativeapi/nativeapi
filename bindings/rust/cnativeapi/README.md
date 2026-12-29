# cnativeapi for Rust

Call the nativeapi C API directly from Rust on Linux, macOS and Windows. Use this crate when you need C handles, raw pointers or callbacks. For automatic handle management, use [`nativeapi`](https://crates.io/crates/nativeapi).

English | [简体中文](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/cnativeapi/README-ZH.md) · [Installation](#installation) · [API reference](https://docs.rs/cnativeapi/latest/cnativeapi/) · [Changelog](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/CHANGELOG.md)

## Desktop APIs

| Feature | What you can do |
| --- | --- |
| Windows | [Set the title](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_window_set_title.html) of a window you already have a handle for. |
| Displays | Get a handle to the [primary display](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_display_manager_get_primary.html). |
| Desktop integration | Check support for the [system tray](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_tray_manager_is_supported.html), [global shortcuts](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_shortcut_manager_is_supported.html) and [screen capture](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_screen_capturer_is_supported.html). |
| Clipboard | Compare [change counts](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_clipboard_get_change_count.html) to detect new content. |
| System info | Read the [operating system name](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_device_info_get_os_name.html) as a C string. |

## Installation

```bash
cargo add cnativeapi@0.6.4
```

Cargo builds the bundled C++ core with CMake and a C++17 compiler. On Debian or Ubuntu, install the GTK 4 and X11 development packages.

```bash
sudo apt install pkg-config libgtk-4-dev libx11-dev libxi-dev
```

For GTK 3, install `libgtk-3-dev` in place of `libgtk-4-dev` and enable the `gtk3` feature or set `NATIVEAPI_LINUX_BACKEND=GTK3`.

## Read and release a C string

Save this as `src/main.rs` and run `cargo run`. The [C header](https://github.com/libnativeapi/nativeapi-core/blob/main/src/capi/device_info_c.h) gives the caller ownership of the returned string. Check for null, copy the text into a Rust `String` and release the original allocation with [`free_c_str`](https://docs.rs/cnativeapi/latest/cnativeapi/fn.free_c_str.html).

```rust
use cnativeapi::{free_c_str, native_device_info_get_os_name};
use std::ffi::CStr;

fn main() {
    // SAFETY: The API returns null or an owned, null-terminated C string.
    let os = unsafe {
        let ptr = native_device_info_get_os_name();
        if ptr.is_null() {
            return;
        }
        let name = CStr::from_ptr(ptr).to_string_lossy().into_owned();
        free_c_str(ptr);
        name
    };
    println!("{os}");
}
```

Check the [C headers](https://github.com/libnativeapi/nativeapi-core/tree/main/src/capi) for each function’s ownership rules. Release owned handles with the matching function, such as `native_display_free` for a primary display. Leave borrowed handles with their owner.

## Build only the modules you need

Set `NATIVEAPI_INCLUDE_MODULES` or `NATIVEAPI_EXCLUDE_MODULES` to a comma-separated list of module names. Calls to excluded symbols will fail to link.

```bash
NATIVEAPI_EXCLUDE_MODULES="accessibility_manager,keyboard_monitor" cargo build
```

## License

MIT
