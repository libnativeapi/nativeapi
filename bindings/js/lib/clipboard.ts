// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";
import { Image } from "./image.ts";

function validClipboardText(value: string | null | undefined): boolean {
  for (const character of value ?? "") {
    const point = character.codePointAt(0)!;
    if (point === 0 || (point >= 0xd800 && point <= 0xdfff)) return false;
  }
  return true;
}

export interface ClipboardData {
  text?: string | null;
  html?: string | null;
  rtf?: string | null;
  image?: Image | null;
  filePaths?: string[];
  isConcealed: boolean;
  isLocalOnly: boolean;
}

export type ClipboardEvent =
  | { type: "changed" };

export class Clipboard {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_clipboard_is_supported();
  }

  static isChangeMonitoringSupported(): boolean {
    return native.native_clipboard_is_change_monitoring_supported();
  }

  static read(callback: (arg0: boolean, arg1: ClipboardData) => void): void {
    native.native_clipboard_read((arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, ({ ...arg1, image: (arg1.image ? wrapHandle(Image, native.retainHandle(arg1.image)) : null) })] as const, (values) => callback(...values)));
  }

  static readAsync(): Promise<ClipboardData> {
    return new Promise((resolve, reject) => this.read((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  static readText(callback: (arg0: boolean, arg1: string | null) => void): void {
    native.native_clipboard_read_text((arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  static readTextAsync(): Promise<string | null> {
    return new Promise((resolve, reject) => this.readText((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  static readHtml(callback: (arg0: boolean, arg1: string | null) => void): void {
    native.native_clipboard_read_html((arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  static readHtmlAsync(): Promise<string | null> {
    return new Promise((resolve, reject) => this.readHtml((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  static readRtf(callback: (arg0: boolean, arg1: string | null) => void): void {
    native.native_clipboard_read_rtf((arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  static readRtfAsync(): Promise<string | null> {
    return new Promise((resolve, reject) => this.readRtf((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  static readImage(callback: (arg0: boolean, arg1: Image | null) => void): void {
    native.native_clipboard_read_image((arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, (arg1 ? wrapHandle(Image, native.retainHandle(arg1)) : null)] as const, (values) => callback(...values)));
  }

  static readImageAsync(): Promise<Image | null> {
    return new Promise((resolve, reject) => this.readImage((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  static readFilePaths(callback: (arg0: boolean, arg1: string[]) => void): void {
    native.native_clipboard_read_file_paths((arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  static readFilePathsAsync(): Promise<string[]> {
    return new Promise((resolve, reject) => this.readFilePaths((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  static readFormatBase64(format: string, callback: (arg0: boolean, arg1: string | null) => void): void {
    native.native_clipboard_read_format_base64(format, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  static write(data: ClipboardData): boolean {
    if (!validClipboardText(data.text) || !validClipboardText(data.html) || !validClipboardText(data.rtf) || (data.filePaths ?? []).some(path => !validClipboardText(path))) return false;
    return native.native_clipboard_write(({ ...data, image: data.image?.nativeHandle ?? 0n }));
  }

  static writeText(text: string): boolean {
    if (!validClipboardText(text)) return false;
    return native.native_clipboard_write_text(text);
  }

  static writeAsync(data: ClipboardData, callback: (arg0: boolean) => void): void {
    if (!validClipboardText(data.text) || !validClipboardText(data.html) || !validClipboardText(data.rtf) || (data.filePaths ?? []).some(path => !validClipboardText(path))) { callback(false); return; }
    native.native_clipboard_write_async(({ ...data, image: data.image?.nativeHandle ?? 0n }), callback);
  }

  static writeTextAsync(text: string, callback: (arg0: boolean) => void): void {
    if (!validClipboardText(text)) { callback(false); return; }
    native.native_clipboard_write_text_async(text, callback);
  }

  static writeHtml(html: string): boolean {
    if (!validClipboardText(html)) return false;
    return native.native_clipboard_write_html(html);
  }

  static writeRtf(rtf: string): boolean {
    if (!validClipboardText(rtf)) return false;
    return native.native_clipboard_write_rtf(rtf);
  }

  static writeImage(image: Image | null): boolean {
    return native.native_clipboard_write_image(image?.nativeHandle ?? 0n);
  }

  static writeFilePaths(filePaths: string[]): boolean {
    if (filePaths.some(path => !validClipboardText(path))) return false;
    return native.native_clipboard_write_file_paths(filePaths);
  }

  static writeFormatBase64(format: string, base64Data: string): boolean {
    if (!validClipboardText(format) || !validClipboardText(base64Data)) return false;
    return native.native_clipboard_write_format_base64(format, base64Data);
  }

  static clear(): boolean {
    return native.native_clipboard_clear();
  }

  static getChangeCount(): number {
    return native.native_clipboard_get_change_count();
  }

  static isConcealed(): boolean {
    return native.native_clipboard_is_concealed();
  }

  static hasText(): boolean {
    return native.native_clipboard_has_text();
  }

  static hasHtml(): boolean {
    return native.native_clipboard_has_html();
  }

  static hasRtf(): boolean {
    return native.native_clipboard_has_rtf();
  }

  static hasImage(): boolean {
    return native.native_clipboard_has_image();
  }

  static hasFilePaths(): boolean {
    return native.native_clipboard_has_file_paths();
  }

  static hasImageFile(): boolean {
    return native.native_clipboard_has_image_file();
  }

  static hasFormat(format: string): boolean {
    return native.native_clipboard_has_format(format);
  }

  static isMonitoring(): boolean {
    return native.native_clipboard_is_monitoring();
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  static addListener(listener: (event: ClipboardEvent) => void | Promise<void>): number {
    return native.native_clipboard_add_listener((event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as ClipboardEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  static removeListener(listenerId: number): boolean {
    return native.native_clipboard_remove_listener(listenerId);
  }
}

/** A native ClipboardScope, held through an owned handle. */
export class ClipboardScope extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_clipboard_scope_free : undefined);
  }

  static isSupported(): boolean {
    return native.native_clipboard_scope_is_supported();
  }

  static createUnique(): ClipboardScope | null {
    return wrapHandle(ClipboardScope, native.native_clipboard_scope_create_unique());
  }

  static fromName(name: string): ClipboardScope | null {
    return wrapHandle(ClipboardScope, native.native_clipboard_scope_from_name(name));
  }

  get name(): string {
    return native.native_clipboard_scope_get_name(this.nativeHandle);
  }

  get isUnique(): boolean {
    return native.native_clipboard_scope_is_unique(this.nativeHandle);
  }

  get isReleased(): boolean {
    return native.native_clipboard_scope_is_released(this.nativeHandle);
  }

  release(): void {
    native.native_clipboard_scope_release(this.nativeHandle);
  }

  read(callback: (arg0: boolean, arg1: ClipboardData) => void): void {
    native.native_clipboard_scope_read(this.nativeHandle, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, ({ ...arg1, image: (arg1.image ? wrapHandle(Image, native.retainHandle(arg1.image)) : null) })] as const, (values) => callback(...values)));
  }

  readAsync(): Promise<ClipboardData> {
    return new Promise((resolve, reject) => this.read((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  readText(callback: (arg0: boolean, arg1: string | null) => void): void {
    native.native_clipboard_scope_read_text(this.nativeHandle, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  readTextAsync(): Promise<string | null> {
    return new Promise((resolve, reject) => this.readText((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  readHtml(callback: (arg0: boolean, arg1: string | null) => void): void {
    native.native_clipboard_scope_read_html(this.nativeHandle, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  readHtmlAsync(): Promise<string | null> {
    return new Promise((resolve, reject) => this.readHtml((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  readRtf(callback: (arg0: boolean, arg1: string | null) => void): void {
    native.native_clipboard_scope_read_rtf(this.nativeHandle, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  readRtfAsync(): Promise<string | null> {
    return new Promise((resolve, reject) => this.readRtf((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  readImage(callback: (arg0: boolean, arg1: Image | null) => void): void {
    native.native_clipboard_scope_read_image(this.nativeHandle, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, (arg1 ? wrapHandle(Image, native.retainHandle(arg1)) : null)] as const, (values) => callback(...values)));
  }

  readImageAsync(): Promise<Image | null> {
    return new Promise((resolve, reject) => this.readImage((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  readFilePaths(callback: (arg0: boolean, arg1: string[]) => void): void {
    native.native_clipboard_scope_read_file_paths(this.nativeHandle, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  readFilePathsAsync(): Promise<string[]> {
    return new Promise((resolve, reject) => this.readFilePaths((success, value) => {
      if (success) resolve(value);
      else reject(new Error("nativeapi: operation failed"));
    }));
  }

  readFormatBase64(format: string, callback: (arg0: boolean, arg1: string | null) => void): void {
    native.native_clipboard_scope_read_format_base64(this.nativeHandle, format, (arg0: any, arg1: any, delivery: bigint) => deliverEvent(delivery, () => [arg0, arg1] as const, (values) => callback(...values)));
  }

  write(data: ClipboardData): boolean {
    if (!validClipboardText(data.text) || !validClipboardText(data.html) || !validClipboardText(data.rtf) || (data.filePaths ?? []).some(path => !validClipboardText(path))) return false;
    return native.native_clipboard_scope_write(this.nativeHandle, ({ ...data, image: data.image?.nativeHandle ?? 0n }));
  }

  writeText(text: string): boolean {
    if (!validClipboardText(text)) return false;
    return native.native_clipboard_scope_write_text(this.nativeHandle, text);
  }

  writeHtml(html: string): boolean {
    if (!validClipboardText(html)) return false;
    return native.native_clipboard_scope_write_html(this.nativeHandle, html);
  }

  writeRtf(rtf: string): boolean {
    if (!validClipboardText(rtf)) return false;
    return native.native_clipboard_scope_write_rtf(this.nativeHandle, rtf);
  }

  writeImage(image: Image | null): boolean {
    return native.native_clipboard_scope_write_image(this.nativeHandle, image?.nativeHandle ?? 0n);
  }

  writeFilePaths(filePaths: string[]): boolean {
    if (filePaths.some(path => !validClipboardText(path))) return false;
    return native.native_clipboard_scope_write_file_paths(this.nativeHandle, filePaths);
  }

  writeFormatBase64(format: string, base64Data: string): boolean {
    if (!validClipboardText(format) || !validClipboardText(base64Data)) return false;
    return native.native_clipboard_scope_write_format_base64(this.nativeHandle, format, base64Data);
  }

  clear(): boolean {
    return native.native_clipboard_scope_clear(this.nativeHandle);
  }

  get changeCount(): number {
    return native.native_clipboard_scope_get_change_count(this.nativeHandle);
  }

  get isConcealed(): boolean {
    return native.native_clipboard_scope_is_concealed(this.nativeHandle);
  }

  get hasText(): boolean {
    return native.native_clipboard_scope_has_text(this.nativeHandle);
  }

  get hasHtml(): boolean {
    return native.native_clipboard_scope_has_html(this.nativeHandle);
  }

  get hasRtf(): boolean {
    return native.native_clipboard_scope_has_rtf(this.nativeHandle);
  }

  get hasImage(): boolean {
    return native.native_clipboard_scope_has_image(this.nativeHandle);
  }

  get hasFilePaths(): boolean {
    return native.native_clipboard_scope_has_file_paths(this.nativeHandle);
  }

  get hasImageFile(): boolean {
    return native.native_clipboard_scope_has_image_file(this.nativeHandle);
  }

  hasFormat(format: string): boolean {
    return native.native_clipboard_scope_has_format(this.nativeHandle, format);
  }

  get isMonitoring(): boolean {
    return native.native_clipboard_scope_is_monitoring(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: ClipboardEvent) => void | Promise<void>): number {
    return native.native_clipboard_scope_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        return event as unknown as ClipboardEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_clipboard_scope_remove_listener(this.nativeHandle, listenerId);
  }
}
