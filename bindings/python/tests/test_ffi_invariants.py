"""FFI safety, callback lifetime, and invariant regression tests."""

from __future__ import annotations

import asyncio
import ctypes
import gc
import threading
import uuid

import pytest

from nativeapi import (
    Clipboard,
    ClipboardData,
    Preferences,
    Shortcut,
    ShortcutOptions,
    ShortcutScope,
)
from nativeapi import _capi as _C
from nativeapi import _runtime as _rt


def test_shortcut_options_callback_survives_gc():
    """C2 regression: ShortcutOptions._to_c() must retain the libffi closure
    through _rt.user_data() rather than passing the temporary ctypes field view."""
    calls: list[int] = []

    def make_shortcut() -> Shortcut:
        def on_activate() -> None:
            calls.append(1)

        options = ShortcutOptions(
            accelerator="Ctrl+F19",
            callback=on_activate,
            description="gc-lifetime-test",
            scope=ShortcutScope.APPLICATION,
            enabled=True,
        )
        return Shortcut.with_id_and_options(201, options)

    shortcut = make_shortcut()
    try:
        # Force collection and allocate churn objects to expose any freed closure.
        for _ in range(3):
            gc.collect()
            _ = [object() for _ in range(512)]

        shortcut.invoke()
        shortcut.invoke()
        assert len(calls) == 2
    finally:
        shortcut.dispose()


def test_string_list_preserves_empty_and_null_entries():
    """C16 regression: both empty strings and NULL items in native_string_list_t
    must round-trip as '' rather than being dropped."""
    values = ["alpha", "", "你好", ""]
    raw = _rt.str_list(values)
    assert _rt.read_str_list(raw) == values

    arr = (ctypes.c_char_p * 3)(b"a", None, b"b")
    raw_with_null = _C.native_string_list_t(
        ctypes.cast(arr, ctypes.POINTER(ctypes.c_char_p)), 3
    )
    assert _rt.read_str_list(raw_with_null) == ["a", "", "b"]


def test_deliver_callback_passes_false_when_inactive_or_exception(monkeypatch):
    """C19/C20 regression: deliver_callback must pass accept=False when delivery
    is inactive or when invoke() raises."""
    completions: list[tuple[int, bool]] = []
    active = {"value": True}

    monkeypatch.setattr(_rt, "_delivery_active", lambda _d: active["value"])
    monkeypatch.setattr(
        _rt,
        "_delivery_complete",
        lambda delivery, accept: completions.append((delivery, accept)) or True,
    )

    called = 0

    def ok() -> None:
        nonlocal called
        called += 1

    _rt.deliver_callback(11, ok)
    assert called == 1
    assert completions[-1] == (11, True)

    def boom() -> None:
        raise RuntimeError("boom")

    with pytest.raises(RuntimeError, match="boom"):
        _rt.deliver_callback(12, boom)
    assert completions[-1] == (12, False)

    active["value"] = False
    _rt.deliver_callback(13, ok)
    assert called == 1
    assert completions[-1] == (13, False)


def test_read_async_resolves_and_rejects_from_worker_thread():
    """C19 regression: read_async must resolve the Future via call_soon_threadsafe
    when the native completion runs on a non-event-loop thread."""

    async def scenario() -> None:
        def read_ok(complete) -> None:
            threading.Thread(
                target=lambda: complete(True, "from-worker"), daemon=True
            ).start()

        assert await _rt.read_async(read_ok) == "from-worker"

        def read_fail(complete) -> None:
            threading.Thread(
                target=lambda: complete(False, None), daemon=True
            ).start()

        with pytest.raises(_rt.NativeApiError):
            await _rt.read_async(read_fail)

    asyncio.run(scenario())


def test_clipboard_rejects_nul_in_rtf_and_all_fields():
    assert not Clipboard.write_text("a\0b")
    assert not Clipboard.write_html("\ud800")
    assert not Clipboard.write_rtf("{\\rtf1 a\0b}")
    assert not Clipboard.write(ClipboardData(text="\0"))
    assert not Clipboard.write(ClipboardData(rtf="{\\rtf1 \0}"))
    assert not Clipboard.write_file_paths(["/tmp/a\0b"])


def test_borrowed_handle_dispose_does_not_free_owned_handle():
    scope = f"nativeapi-python-invariants-{uuid.uuid4().hex}"
    owned = Preferences.with_scope(scope)
    assert owned is not None
    try:
        borrowed = Preferences._borrowed(owned.native_handle)
        assert borrowed is not None
        borrowed.dispose()
        assert borrowed.native_handle == 0

        # Owned handle must still be valid and usable.
        assert owned.set("empty", "")
        assert owned.get("empty", "fallback") == ""
        assert owned.set("k", "v")
        assert owned.get("k", "fallback") == "v"
        owned.clear()
    finally:
        owned.dispose()
        owned.dispose()


def test_bytes_helpers_preserve_embedded_nul_and_empty():
    payload = b"\x00\x01\x00\xff\x42\x00"
    view = _rt.bytes_view(payload)
    assert view.length == len(payload)
    assert _rt.read_bytes(view) == payload

    owned = _rt.bytes_owned(payload)
    assert owned.length == len(payload)
    assert _rt.read_bytes(owned) == payload

    empty_view = _rt.bytes_view(b"")
    assert empty_view.length == 0
    assert _rt.read_bytes(empty_view) == b""

    empty_owned = _rt.bytes_owned(b"")
    assert empty_owned.length == 0
    assert _rt.read_bytes(empty_owned) == b""
    _C.free_native_bytes(_C.native_bytes_t(None, 0))
