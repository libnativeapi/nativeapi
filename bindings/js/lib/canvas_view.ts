// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native } from "./runtime.ts";
import { Color } from "./color.ts";
import { type Point } from "./geometry.ts";
import { View } from "./view.ts";

export const StrokeLineCap = {
  Butt: 0,
  Round: 1,
  Square: 2,
} as const;
export type StrokeLineCap = (typeof StrokeLineCap)[keyof typeof StrokeLineCap];

export const StrokeLineJoin = {
  Miter: 0,
  Round: 1,
  Bevel: 2,
} as const;
export type StrokeLineJoin = (typeof StrokeLineJoin)[keyof typeof StrokeLineJoin];

export interface PathCommand {
  op: number;
  x1: number;
  y1: number;
  x2: number;
  y2: number;
  x3: number;
  y3: number;
}

export interface GradientStop {
  color: Color;
  location: number;
}

export interface StrokeDash {
  length: number;
}

export interface CanvasStrokeStyle {
  width: number;
  lineCap: StrokeLineCap;
  lineJoin: StrokeLineJoin;
  miterLimit: number;
  dashPhase: number;
}

/** A native CanvasView, held through an owned handle. */
export class CanvasView extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(): CanvasView | null {
    const handle: bigint = native.native_canvas_view_create();
    return handle ? new CanvasView(handle) : null;
  }

  static isAntialiasingControlSupported(): boolean {
    return native.native_canvas_view_is_antialiasing_control_supported();
  }

  setPath(commands: PathCommand[], evenOdd: boolean): void {
    native.native_canvas_view_set_path(this.nativeHandle, commands, evenOdd);
  }

  setFillColor(color: Color): void {
    native.native_canvas_view_set_fill_color(this.nativeHandle, color);
  }

  clearFill(): void {
    native.native_canvas_view_clear_fill(this.nativeHandle);
  }

  setStroke(color: Color, width: number): void {
    native.native_canvas_view_set_stroke(this.nativeHandle, color, width);
  }

  setStrokeStyle(color: Color, style: CanvasStrokeStyle, dashes: StrokeDash[]): void {
    native.native_canvas_view_set_stroke_style(this.nativeHandle, color, style, dashes);
  }

  get strokeStyle(): CanvasStrokeStyle {
    return native.native_canvas_view_get_stroke_style(this.nativeHandle);
  }

  get strokeColor(): Color {
    return native.native_canvas_view_get_stroke_color(this.nativeHandle);
  }

  get hasStroke(): boolean {
    return native.native_canvas_view_has_stroke(this.nativeHandle);
  }

  get strokeDashCount(): number {
    return native.native_canvas_view_get_stroke_dash_count(this.nativeHandle);
  }

  getStrokeDashAt(index: number): number {
    return native.native_canvas_view_get_stroke_dash_at(this.nativeHandle, index);
  }

  clearStroke(): void {
    native.native_canvas_view_clear_stroke(this.nativeHandle);
  }

  setLinearGradient(start: Point, end: Point, stops: GradientStop[]): void {
    native.native_canvas_view_set_linear_gradient(this.nativeHandle, start, end, stops);
  }

  setRadialGradient(center: Point, startRadius: number, endRadius: number, stops: GradientStop[]): void {
    native.native_canvas_view_set_radial_gradient(this.nativeHandle, center, startRadius, endRadius, stops);
  }

  setAngularGradient(center: Point, startAngleDegrees: number, endAngleDegrees: number, stops: GradientStop[]): void {
    native.native_canvas_view_set_angular_gradient(this.nativeHandle, center, startAngleDegrees, endAngleDegrees, stops);
  }

  setAntialiased(isAntialiased: boolean): boolean {
    return native.native_canvas_view_set_antialiased(this.nativeHandle, isAntialiased);
  }

  get isAntialiased(): boolean {
    return native.native_canvas_view_is_antialiased(this.nativeHandle);
  }

  clearDrawing(): void {
    native.native_canvas_view_clear_drawing(this.nativeHandle);
  }
}
