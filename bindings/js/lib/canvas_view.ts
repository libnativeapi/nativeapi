// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native } from "./runtime.ts";
import { Color } from "./color.ts";
import { type Point } from "./geometry.ts";
import { View } from "./view.ts";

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

  clearDrawing(): void {
    native.native_canvas_view_clear_drawing(this.nativeHandle);
  }
}
