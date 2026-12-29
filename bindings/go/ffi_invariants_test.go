package nativeapi

import (
	"fmt"
	"os"
	"reflect"
	"runtime"
	"testing"
	"time"
)

func TestCallbackPanicContainedAcrossCGO(t *testing.T) {
	// C10/C19 regression: panics in Dispatch or native callbacks must be
	// recovered inside exported Go entrypoints instead of crashing the runtime.
	if err := Dispatch(func() {
		panic("intentional panic in Dispatch")
	}); err != nil {
		t.Fatalf("Dispatch failed: %v", err)
	}

	onUI(t, func() {
		shortcut, err := NewShortcut(601, ShortcutOptions{
			Accelerator: "Ctrl+F19",
			Description: "go-panic-test",
			Enabled:     true,
			Callback: func() {
				panic("intentional panic in Shortcut callback")
			},
		})
		if err != nil {
			t.Fatalf("create shortcut failed: %v", err)
		}
		defer shortcut.Release()

		shortcut.Invoke()

		calls := 0
		shortcut.SetCallback(func() { calls++ })
		shortcut.Invoke()
		if calls != 1 {
			t.Errorf("expected callback after panic recovery to run once, got %d", calls)
		}
	})
}

func TestStringsFromCPreservesEmptyStrings(t *testing.T) {
	// C16 regression: empty strings in native_string_list_t round-trip cleanly.
	want := []string{"", "a", "", "你好", ""}
	raw, cleanup := stringsToC(want)
	defer cleanup()
	if got := stringsFromC(raw); !reflect.DeepEqual(got, want) {
		t.Errorf("stringsFromC = %#v, want %#v", got, want)
	}
}

func TestHandleFinalizerAndReleaseIdempotency(t *testing.T) {
	onUI(t, func() {
		scope := fmt.Sprintf("go-invariants-%d-%d", os.Getpid(), time.Now().UnixNano())
		prefs, err := NewPreferencesWithScope(scope)
		if err != nil {
			t.Fatalf("create preferences failed: %v", err)
		}
		prefs.Release()
		prefs.Release()
		if prefs.nativeHandleValue() != 0 {
			t.Errorf("expected handle 0 after Release, got %d", prefs.nativeHandleValue())
		}

		// Exercise GC finalizer fallback without calling Release().
		unreleased, err := NewPreferencesWithScope(scope + "-gc")
		if err != nil {
			t.Fatalf("create gc preferences failed: %v", err)
		}
		if unreleased.nativeHandleValue() == 0 {
			t.Fatal("expected non-zero handle")
		}
	})

	for i := 0; i < 3; i++ {
		runtime.GC()
		onUI(t, func() {})
	}
}

func TestClipboardRejectsNulInRtfAndPaths(t *testing.T) {
	if Clipboard.WriteRtf("{\\rtf1 a\x00b}") == nil {
		t.Fatal("NUL RTF accepted")
	}
	if Clipboard.Write(ClipboardData{Rtf: ptrClipboardTest("\x00")}) == nil {
		t.Fatal("NUL RTF in ClipboardData accepted")
	}
	if Clipboard.WriteFilePaths([]string{"/tmp/a\x00b"}) == nil {
		t.Fatal("NUL file path accepted")
	}
}

func TestBytesRoundTripEmbeddedNulAndEmpty(t *testing.T) {
	want := []byte{0x00, 0x01, 0x00, 0xff, 0x42, 0x00}
	raw, cleanup := bytesToC(want)
	defer cleanup()
	if got := bytesFromC(raw); !reflect.DeepEqual(got, want) {
		t.Errorf("bytesFromC = %#v, want %#v", got, want)
	}

	view, viewCleanup := bytesViewToC(want)
	defer viewCleanup()
	if got := bytesViewFromC(view); !reflect.DeepEqual(got, want) {
		t.Errorf("bytesViewFromC = %#v, want %#v", got, want)
	}

	emptyRaw, emptyCleanup := bytesToC([]byte{})
	defer emptyCleanup()
	if got := bytesFromC(emptyRaw); len(got) != 0 {
		t.Errorf("empty bytesFromC len = %d, want 0", len(got))
	}

	emptyView, emptyViewCleanup := bytesViewToC(nil)
	defer emptyViewCleanup()
	if got := bytesViewFromC(emptyView); len(got) != 0 {
		t.Errorf("empty bytesViewFromC len = %d, want 0", len(got))
	}
}
