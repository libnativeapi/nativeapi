## 参与贡献

开发在 [nativeapi](https://github.com/libnativeapi/nativeapi) 中进行，它包含所有绑定和代码生成器，并以 submodule 的形式检出核心库：

```bash
git clone --recursive https://github.com/libnativeapi/nativeapi.git
```

标有 `AUTO-GENERATED. DO NOT EDIT.` 的文件由 [nativeapi-core](https://github.com/libnativeapi/nativeapi-core) 的 C++ 头文件自动生成。如需修改 C++ API 或各平台实现，请**仅向** [nativeapi-core](https://github.com/libnativeapi/nativeapi-core) 提交 PR，主仓库的生成代码与绑定同步将由维护者在合入后统一处理。除非你修改了 `bindings/` 中的**非生成手写代码**（或 `tools/codegen/`、`specs/`、`examples/`、`website/` 源码），否则请勿向主仓库 `libnativeapi/nativeapi` 提交仅同步 `core` 指针或纯生成物的 PR。

所有问题反馈和功能需求统一提交到 [nativeapi issues](https://github.com/libnativeapi/nativeapi/issues)。请注明涉及的包或绑定、版本、操作系统，并提供最小复现示例。
