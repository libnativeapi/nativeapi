// Headless FFI invariant and regression tests for the JS/TS binding.
import assert from "node:assert/strict";
import { test } from "node:test";

import {
  Clipboard,
  Preferences,
  Shortcut,
  ShortcutScope,
} from "../lib/index.ts";

test("ClipboardData with null optional fields does not throw TypeError (C15)", () => {
  // C15 regression: ToValue emits `null` for missing optional strings, so
  // passing `{ text: null, html: null, rtf: null, image: null }` back into
  // Clipboard.write must not throw TypeError: expected a string.
  assert.doesNotThrow(() => {
    Clipboard.write({
      text: null,
      html: null,
      rtf: null,
      image: null,
      filePaths: [],
      isConcealed: false,
      isLocalOnly: false,
    });
  });

  // Invalid NUL payload alongside null sibling fields still returns false cleanly.
  assert.equal(
    Clipboard.write({
      text: null,
      html: null,
      rtf: "{\\rtf1 a\0b}",
      image: null,
      filePaths: [],
      isConcealed: false,
      isLocalOnly: false,
    }),
    false,
  );
});

test("Clipboard rejects NUL and malformed UTF-16 including rtf", () => {
  assert.equal(Clipboard.writeText("a\0b"), false);
  assert.equal(Clipboard.writeHtml("\ud800"), false);
  assert.equal(Clipboard.writeRtf("{\\rtf1 a\0b}"), false);
  assert.equal(Clipboard.write({ rtf: "\0", isConcealed: false, isLocalOnly: false }), false);
  assert.equal(Clipboard.write({ text: "\0", isConcealed: false, isLocalOnly: false }), false);
  assert.equal(Clipboard.writeFilePaths(["/tmp/a\0b"]), false);
});

test("ShortcutOptions callback invokes cleanly and parse errors do not leak callbacks (C15)", () => {
  let calls = 0;
  const shortcut = Shortcut.createWithIdAndOptions(81, {
    accelerator: "Ctrl+F19",
    callback: () => {
      calls += 1;
    },
    description: "js-callback-test",
    scope: ShortcutScope.Application,
    enabled: true,
  })!;
  assert.ok(shortcut);
  try {
    shortcut.invoke();
    assert.equal(calls, 1);

    shortcut.setDescription("updated");
    assert.equal(shortcut.description, "updated");
  } finally {
    shortcut.dispose();
    shortcut.dispose();
  }

  // Repeatedly fail parsing a field *after* `callback` to prove the allocated
  // callback token/TSFN is cleaned up instead of leaking or keeping the loop alive.
  for (let i = 0; i < 32; i++) {
    assert.throws(
      () =>
        Shortcut.createWithIdAndOptions(82 + i, {
          accelerator: "Ctrl+F19",
          callback: () => {},
          description: 12345 as unknown as string,
          scope: ShortcutScope.Application,
          enabled: true,
        }),
      TypeError,
    );
  }
});

test("Preferences preserves empty strings and UTF-8 values", () => {
  const scope = `nativeapi-js-invariants-${process.pid}-${Date.now()}`;
  const prefs = Preferences.createWithScope(scope)!;
  assert.ok(prefs);
  try {
    assert.equal(prefs.set("empty", ""), true);
    assert.equal(prefs.contains("empty"), true);
    assert.notEqual(prefs.get("empty", "fallback"), "fallback");
    assert.equal(prefs.set("utf8", "Hello 世界"), true);
    assert.equal(prefs.get("utf8", "fallback"), "Hello 世界");
    assert.equal(prefs.clear(), true);
  } finally {
    prefs.dispose();
    prefs.dispose();
  }
});
