"""AppKit label metrics and lifetime via the public Python binding."""

import subprocess
import sys

import pytest

from nativeapi import Label

pytestmark = pytest.mark.skipif(sys.platform != "darwin", reason="AppKit label tests")


def test_label_height_and_spacing_reset():
    with Label("Morning\nEvening") as label:
        natural = label.intrinsic_size.height
        assert label.line_height == 0
        label.set_line_height(26)
        fixed = label.intrinsic_size.height
        assert label.line_height == 26
        assert fixed == 52
        label.set_line_spacing(4)
        assert label.intrinsic_size.height == fixed + 4
        label.set_line_height(0)
        label.set_line_spacing(0)
        assert label.intrinsic_size.height == natural


def test_retained_label_at_interpreter_shutdown():
    # Keep a C handle alive until static destruction of the process handle table.
    subprocess.run(
        [sys.executable, "-c", "from nativeapi import Label; item = Label('Hello')"],
        check=True,
        timeout=20,
    )
