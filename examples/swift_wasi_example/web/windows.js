import { createWindowHost } from './window-host.js';
import { createApplicationHost } from './application-host.js';
import { createClipboardHost } from './clipboard-host.js';
import { createFileDialogHost } from './file-dialog-host.js';
import { createMessageDialogHost } from './message-dialog-host.js';
import { createUrlOpenerHost } from './url-opener-host.js';

export async function runWindows(module, wasi, verify) {
  const link = document.createElement('link');
  link.rel = 'stylesheet';
  link.href = './window-host.css';
  await new Promise((resolve, reject) => {
    link.onload = resolve;
    link.onerror = reject;
    document.head.append(link);
  });
  const desktop = document.getElementById('desktop');
  desktop.hidden = false;
  const host = createWindowHost(desktop);
  const applicationHost = createApplicationHost();
  const clipboardHost = createClipboardHost();
  const fileDialogHost = createFileDialogHost();
  const messageDialogHost = createMessageDialogHost();
  const urlOpenerHost = createUrlOpenerHost();
  const instance = await WebAssembly.instantiate(module, {
    wasi_snapshot_preview1: wasi.wasiImport,
    nativeapi_window: host.imports,
    nativeapi_application: applicationHost.imports,
    nativeapi_clipboard: clipboardHost.imports,
    nativeapi_file_dialog: fileDialogHost.imports,
    nativeapi_message_dialog: messageDialogHost.imports,
    nativeapi_url_opener: urlOpenerHost.imports,
  });
  wasi.initialize(instance);
  host.attach(instance);
  if (typeof instance.exports.nativeapi_application_attach === 'function') {
    applicationHost.attach(instance);
  }
  if (typeof instance.exports.nativeapi_clipboard_attach === 'function') {
    clipboardHost.attach(instance);
  }
  if (typeof instance.exports.nativeapi_file_dialog_attach === 'function') {
    fileDialogHost.attach(instance);
  }
  if (typeof instance.exports.nativeapi_message_dialog_attach === 'function') {
    messageDialogHost.attach(instance);
  }
  if (typeof instance.exports.nativeapi_url_opener_attach === 'function') {
    urlOpenerHost.attach(instance);
  }
  const exitCode = instance.exports.__main_argc_argv(0, 0);
  const [main, panel] = desktop.querySelectorAll('.nativeapi-frame');
  if (!main || !panel) throw new Error('Expected two windows from Swift');

  // The guest owns the frames. An application can mount any renderer here.
  const content = frame => host.content(Number(frame.dataset.windowId));
  content(main).style.background = 'linear-gradient(135deg, #12445f, #287667)';
  content(main).innerHTML = '<h2 style="margin:24px;color:white">Workspace</h2>';
  content(panel).innerHTML = `
    <div style="margin:20px;font:14px system-ui">
      <h3>Appearance</h3>
      <label><input type="checkbox"> Dark workspace</label>
    </div>`;
  content(panel).querySelector('input').onchange = event => {
    content(main).style.filter = event.target.checked ? 'brightness(.55)' : '';
  };

  if (verify) {
    const check = (condition, message) => { if (!condition) throw new Error(message); };
    check(panel.getAttribute('aria-label') === 'Settings · 设置', 'UTF-8 title');
    const panelWidth = Math.min(340, desktop.clientWidth);
    check(panel.offsetWidth === panelWidth && panel.offsetHeight === 220, 'Panel bounds');
    check(main.offsetWidth === desktop.clientWidth && main.offsetHeight === desktop.clientHeight,
          'Maximized workspace');
    panel.querySelector('.nativeapi-maximize').click();
    check(panel.offsetWidth === desktop.clientWidth, 'Maximize');
    panel.querySelector('.nativeapi-maximize').click();
    check(panel.offsetWidth === panelWidth, 'Unmaximize');
    panel.querySelector('.nativeapi-minimize').click();
    check(panel.hidden && main.dataset.focused === 'true', 'Minimize and refocus');
    desktop.querySelector('.nativeapi-restore:not([hidden])').click();
    check(!panel.hidden && panel.dataset.focused === 'true', 'Restore');
    panel.querySelector('.nativeapi-close').click();
    check(!panel.isConnected && main.dataset.focused === 'true', 'Close and refocus');
    urlOpenerHost.dispose();
    messageDialogHost.dispose();
    fileDialogHost.dispose();
    clipboardHost.dispose();
    applicationHost.dispose();
    host.dispose();
    check(!desktop.childElementCount, 'Host cleanup');
  }
  return exitCode;
}
