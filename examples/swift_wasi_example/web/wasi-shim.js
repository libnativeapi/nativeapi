// Minimal zero-dependency WASI Preview 1 browser shim for single-threaded Swift WASI modules.
// Requires no SharedArrayBuffer or COOP/COEP headers.

const ERRNO_SUCCESS = 0;
const ERRNO_BADF = 8;
const ERRNO_NOSYS = 52;

const FILETYPE_CHARACTER_DEVICE = 2;

class WasiExit extends Error {
  constructor(code) {
    super(`WASI process exited with code ${code}`);
    this.code = code;
  }
}

export function createBrowserWasi({ args = ['app.wasm'], env = {}, onStdout, onStderr } = {}) {
  const encoder = new TextEncoder();
  const decoder = new TextDecoder('utf-8');
  let memory = null;

  const argBytes = args.map((a) => encoder.encode(`${a}\0`));
  const envBytes = Object.entries(env).map(([k, v]) => encoder.encode(`${k}=${v}\0`));

  function view() {
    return new DataView(memory.buffer);
  }

  function u8() {
    return new Uint8Array(memory.buffer);
  }

  const imports = {
    args_sizes_get(argcPtr, argvBufSizePtr) {
      const dv = view();
      dv.setUint32(argcPtr, argBytes.length, true);
      dv.setUint32(
        argvBufSizePtr,
        argBytes.reduce((sum, b) => sum + b.length, 0),
        true,
      );
      return ERRNO_SUCCESS;
    },
    args_get(argvPtr, argvBufPtr) {
      const dv = view();
      const bytes = u8();
      let bufOffset = argvBufPtr;
      for (let i = 0; i < argBytes.length; i++) {
        dv.setUint32(argvPtr + i * 4, bufOffset, true);
        bytes.set(argBytes[i], bufOffset);
        bufOffset += argBytes[i].length;
      }
      return ERRNO_SUCCESS;
    },
    environ_sizes_get(countPtr, bufSizePtr) {
      const dv = view();
      dv.setUint32(countPtr, envBytes.length, true);
      dv.setUint32(
        bufSizePtr,
        envBytes.reduce((sum, b) => sum + b.length, 0),
        true,
      );
      return ERRNO_SUCCESS;
    },
    environ_get(environPtr, environBufPtr) {
      const dv = view();
      const bytes = u8();
      let bufOffset = environBufPtr;
      for (let i = 0; i < envBytes.length; i++) {
        dv.setUint32(environPtr + i * 4, bufOffset, true);
        bytes.set(envBytes[i], bufOffset);
        bufOffset += envBytes[i].length;
      }
      return ERRNO_SUCCESS;
    },
    clock_res_get(clockId, resPtr) {
      const dv = view();
      dv.setBigUint64(resPtr, clockId === 0 ? 1_000_000n : 1_000n, true);
      return ERRNO_SUCCESS;
    },
    clock_time_get(clockId, _precision, timePtr) {
      const dv = view();
      const ns =
        clockId === 0
          ? BigInt(Date.now()) * 1_000_000n
          : BigInt(Math.round(performance.now() * 1_000_000));
      dv.setBigUint64(timePtr, ns, true);
      return ERRNO_SUCCESS;
    },
    random_get(bufPtr, bufLen) {
      const bytes = u8();
      let offset = 0;
      while (offset < bufLen) {
        const chunk = Math.min(65536, bufLen - offset);
        crypto.getRandomValues(bytes.subarray(bufPtr + offset, bufPtr + offset + chunk));
        offset += chunk;
      }
      return ERRNO_SUCCESS;
    },
    fd_fdstat_get(fd, statPtr) {
      if (fd < 0 || fd > 2) return ERRNO_BADF;
      const dv = view();
      dv.setUint8(statPtr, FILETYPE_CHARACTER_DEVICE);
      dv.setUint16(statPtr + 2, 0, true);
      dv.setBigUint64(statPtr + 8, 0n, true);
      dv.setBigUint64(statPtr + 16, 0n, true);
      return ERRNO_SUCCESS;
    },
    fd_fdstat_set_flags() {
      return ERRNO_NOSYS;
    },
    fd_filestat_get() {
      return ERRNO_BADF;
    },
    fd_filestat_set_size() {
      return ERRNO_NOSYS;
    },
    fd_filestat_set_times() {
      return ERRNO_NOSYS;
    },
    fd_prestat_get() {
      return ERRNO_BADF;
    },
    fd_prestat_dir_name() {
      return ERRNO_BADF;
    },
    fd_close(fd) {
      return fd >= 0 && fd <= 2 ? ERRNO_SUCCESS : ERRNO_BADF;
    },
    fd_read(_fd, _iovs, _iovsLen, nreadPtr) {
      view().setUint32(nreadPtr, 0, true);
      return ERRNO_SUCCESS;
    },
    fd_pread() {
      return ERRNO_BADF;
    },
    fd_readdir() {
      return ERRNO_BADF;
    },
    fd_seek() {
      return ERRNO_NOSYS;
    },
    fd_sync() {
      return ERRNO_SUCCESS;
    },
    fd_tell() {
      return ERRNO_NOSYS;
    },
    fd_write(fd, iovsPtr, iovsLen, nwrittenPtr) {
      const dv = view();
      const bytes = u8();
      let total = 0;
      let text = '';
      for (let i = 0; i < iovsLen; i++) {
        const ptr = dv.getUint32(iovsPtr + i * 8, true);
        const len = dv.getUint32(iovsPtr + i * 8 + 4, true);
        text += decoder.decode(bytes.subarray(ptr, ptr + len), { stream: true });
        total += len;
      }
      text += decoder.decode();
      dv.setUint32(nwrittenPtr, total, true);
      if (fd === 1) {
        if (onStdout) onStdout(text);
        else console.log(text);
      } else if (fd === 2) {
        if (onStderr) onStderr(text);
        else console.error(text);
      } else {
        return ERRNO_BADF;
      }
      return ERRNO_SUCCESS;
    },
    path_create_directory() {
      return ERRNO_NOSYS;
    },
    path_filestat_get() {
      return ERRNO_NOSYS;
    },
    path_filestat_set_times() {
      return ERRNO_NOSYS;
    },
    path_link() {
      return ERRNO_NOSYS;
    },
    path_open() {
      return ERRNO_NOSYS;
    },
    path_readlink() {
      return ERRNO_NOSYS;
    },
    path_remove_directory() {
      return ERRNO_NOSYS;
    },
    path_rename() {
      return ERRNO_NOSYS;
    },
    path_symlink() {
      return ERRNO_NOSYS;
    },
    path_unlink_file() {
      return ERRNO_NOSYS;
    },
    poll_oneoff() {
      return ERRNO_NOSYS;
    },
    sched_yield() {
      return ERRNO_SUCCESS;
    },
    proc_exit(code) {
      throw new WasiExit(code);
    },
  };

  return {
    wasiImport: imports,
    initialize(instance) {
      memory = instance.exports.memory;
      instance.exports._initialize();
    },
    start(instance) {
      memory = instance.exports.memory;
      try {
        instance.exports._start();
        return 0;
      } catch (err) {
        if (err instanceof WasiExit) {
          return err.code;
        }
        throw err;
      }
    },
  };
}
