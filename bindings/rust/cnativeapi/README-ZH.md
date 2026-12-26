# cnativeapi 的 Rust 绑定

在 Linux、macOS 和 Windows 上用 Rust 直接调用 nativeapi 的 C 接口，操作原生句柄、指针和回调。如果希望由库自动管理句柄生命周期，可以使用 [`nativeapi`](https://crates.io/crates/nativeapi)。

[English](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/cnativeapi/README.md) | 简体中文 · [安装](#安装) · [API 参考](https://docs.rs/cnativeapi/latest/cnativeapi/) · [变更日志](https://github.com/libnativeapi/nativeapi/blob/main/bindings/rust/CHANGELOG.md)

## 桌面功能

| 功能 | 可以做什么 |
| --- | --- |
| 窗口 | 通过已有窗口句柄[设置窗口标题](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_window_set_title.html)。 |
| 显示器 | 获取[主显示器](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_display_manager_get_primary.html)的句柄。 |
| 桌面集成 | 检查系统是否支持[托盘](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_tray_manager_is_supported.html)、[全局快捷键](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_shortcut_manager_is_supported.html)和[屏幕捕获](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_screen_capturer_is_supported.html)。 |
| 剪贴板 | 比较两次读取的[变更计数](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_clipboard_get_change_count.html)，判断内容是否更新。 |
| 系统信息 | 读取 C 字符串形式的[操作系统名称](https://docs.rs/cnativeapi/latest/cnativeapi/fn.native_device_info_get_os_name.html)。 |

## 安装

```bash
cargo add cnativeapi@0.6.4
```

Cargo 使用 CMake 和支持 C++17 的编译器构建包内的核心库。在 Debian 或 Ubuntu 上，还需安装 GTK 4 和 X11 开发包。

```bash
sudo apt install pkg-config libgtk-4-dev libx11-dev libxi-dev
```

如需 GTK 3，将 `libgtk-4-dev` 换成 `libgtk-3-dev`，并启用 Cargo 的 `gtk3` 特性或设置 `NATIVEAPI_LINUX_BACKEND=GTK3`。

## 读取并释放 C 字符串

将以下代码保存为 `src/main.rs`，运行 `cargo run`。[C 头文件](https://github.com/libnativeapi/nativeapi-core/blob/main/src/capi/device_info_c.h)说明返回的字符串由调用方持有。先检查空指针，再将文本复制到 Rust 的 `String` 中，最后用 [`free_c_str`](https://docs.rs/cnativeapi/latest/cnativeapi/fn.free_c_str.html) 释放原始内存。

```rust
use cnativeapi::{free_c_str, native_device_info_get_os_name};
use std::ffi::CStr;

fn main() {
    // SAFETY: 接口返回空指针或由调用方持有、以空字符结尾的 C 字符串。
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

每个函数的所有权约定见 [C 头文件](https://github.com/libnativeapi/nativeapi-core/tree/main/src/capi)。对调用方持有的句柄，使用对应的释放函数，例如用 `native_display_free` 释放主显示器句柄。借用的句柄由原持有者释放。

## 按需构建模块

用 `NATIVEAPI_INCLUDE_MODULES` 或 `NATIVEAPI_EXCLUDE_MODULES` 指定模块，多个名称用逗号分隔。调用被排除的符号会导致链接失败。

```bash
NATIVEAPI_EXCLUDE_MODULES="accessibility_manager,keyboard_monitor" cargo build
```

## 许可证

MIT
