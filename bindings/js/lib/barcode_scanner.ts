// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";
import { type Rectangle, type Size } from "./geometry.ts";
import { Image } from "./image.ts";

export const BarcodeFormat = {
  Unknown: 0,
  QrCode: 1,
  Aztec: 2,
  DataMatrix: 4,
  Pdf417: 8,
  Code128: 16,
  Code39: 32,
  Code93: 64,
  Codabar: 128,
  Ean13: 256,
  Ean8: 512,
  Itf: 1024,
  UpcA: 2048,
  UpcE: 4096,
} as const;
export type BarcodeFormat = (typeof BarcodeFormat)[keyof typeof BarcodeFormat];

export const BarcodeScanStatus = {
  Ok: 0,
  Cancelled: 1,
  PermissionDenied: 2,
  Failed: 3,
  Unsupported: 4,
} as const;
export type BarcodeScanStatus = (typeof BarcodeScanStatus)[keyof typeof BarcodeScanStatus];

export interface BarcodeScanOptions {
  formatMask: number;
  allowGalleryImport: boolean;
  enableAutoZoom: boolean;
}

/** A native Barcode, held through an owned handle. */
export class Barcode extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_barcode_free : undefined);
  }

  get format(): BarcodeFormat {
    return native.native_barcode_get_format(this.nativeHandle);
  }

  get text(): string {
    return native.native_barcode_get_text(this.nativeHandle);
  }

  get rawBytesBase64(): string {
    return native.native_barcode_get_raw_bytes_base64(this.nativeHandle);
  }

  get bounds(): Rectangle {
    return native.native_barcode_get_bounds(this.nativeHandle);
  }
}

/** A native BarcodeScanSession, held through an owned handle. */
export class BarcodeScanSession extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_barcode_scan_session_free : undefined);
  }

  get status(): BarcodeScanStatus {
    return native.native_barcode_scan_session_get_status(this.nativeHandle);
  }

  get errorMessage(): string {
    return native.native_barcode_scan_session_get_error_message(this.nativeHandle);
  }

  get barcodes(): Barcode[] {
    return (native.native_barcode_scan_session_get_barcodes(this.nativeHandle) as bigint[]).map((handle) => new Barcode(handle));
  }
}

export class BarcodeScanner {
  private constructor() {}

  static isSystemScannerSupported(): boolean {
    return native.native_barcode_scanner_is_system_scanner_supported();
  }

  static isImageDetectionSupported(): boolean {
    return native.native_barcode_scanner_is_image_detection_supported();
  }

  static scanWithSystemUi(options: BarcodeScanOptions, callback: (arg0: BarcodeScanSession | null) => void): void {
    native.native_barcode_scanner_scan_with_system_ui(options, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [(arg0 ? wrapHandle(BarcodeScanSession, native.retainHandle(arg0)) : null)] as const, (values) => callback(...values)));
  }

  static detectInImage(image: Image | null, formatMask: number, callback: (arg0: BarcodeScanSession | null) => void): void {
    native.native_barcode_scanner_detect_in_image(image?.nativeHandle ?? 0n, formatMask, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [(arg0 ? wrapHandle(BarcodeScanSession, native.retainHandle(arg0)) : null)] as const, (values) => callback(...values)));
  }

  static generateBarcode(content: string, format: BarcodeFormat, pixelSize: Size): Image | null {
    return wrapHandle(Image, native.native_barcode_scanner_generate_barcode(content, format, pixelSize));
  }
}
