// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, NativeObject, wrapHandle, deliverEvent } from "./runtime.ts";
import { Color } from "./color.ts";
import { EventRequest } from "./event_request.ts";
import { EdgeInsets, type Rectangle, type Size } from "./geometry.ts";
import { Image } from "./image.ts";
import { Window } from "./window.ts";

export type ViewId = number;

export const ViewLayout = {
  Absolute: 0,
  Row: 1,
  Column: 2,
} as const;
export type ViewLayout = (typeof ViewLayout)[keyof typeof ViewLayout];

export const ViewAlignment = {
  Stretch: 0,
  Start: 1,
  Center: 2,
  End: 3,
} as const;
export type ViewAlignment = (typeof ViewAlignment)[keyof typeof ViewAlignment];

export const TextAlignment = {
  Start: 0,
  Center: 1,
  End: 2,
} as const;
export type TextAlignment = (typeof TextAlignment)[keyof typeof TextAlignment];

export const TextVerticalAlignment = {
  Top: 0,
  Center: 1,
  Bottom: 2,
} as const;
export type TextVerticalAlignment = (typeof TextVerticalAlignment)[keyof typeof TextVerticalAlignment];

export const TextTruncationMode = {
  Tail: 0,
  Head: 1,
  Middle: 2,
  None: 3,
} as const;
export type TextTruncationMode = (typeof TextTruncationMode)[keyof typeof TextTruncationMode];

export const ViewCursor = {
  Inherit: 0,
  Default: 1,
  Pointer: 2,
  Text: 3,
  Crosshair: 4,
  Grab: 5,
  Grabbing: 6,
  ResizeHorizontal: 7,
  ResizeVertical: 8,
  NotAllowed: 9,
} as const;
export type ViewCursor = (typeof ViewCursor)[keyof typeof ViewCursor];

export const ViewBackend = {
  Native: 0,
  WinUi3: 1,
} as const;
export type ViewBackend = (typeof ViewBackend)[keyof typeof ViewBackend];

export const TextInkMetricsSource = {
  Unavailable: 0,
  NativeGlyphBounds: 1,
  NativeOverhang: 2,
} as const;
export type TextInkMetricsSource = (typeof TextInkMetricsSource)[keyof typeof TextInkMetricsSource];

export const ViewFeature = {
  FixedLineHeight: 0,
  TextTruncation: 1,
  FontWeightResolution: 2,
  RoundedCornerClipping: 3,
  Antialiasing: 4,
  PartialCapture: 5,
  FrameNotification: 6,
} as const;
export type ViewFeature = (typeof ViewFeature)[keyof typeof ViewFeature];

export const ViewFeatureSupport = {
  Unknown: 0,
  Native: 1,
  Approximate: 2,
  StoredOnly: 3,
  Unavailable: 4,
} as const;
export type ViewFeatureSupport = (typeof ViewFeatureSupport)[keyof typeof ViewFeatureSupport];

export const ControlKind = {
  Button: 0,
  Checkbox: 1,
  Picker: 2,
} as const;
export type ControlKind = (typeof ControlKind)[keyof typeof ControlKind];

export const ViewPointerEventKind = {
  Down: 0,
  Move: 1,
  Up: 2,
  Cancel: 3,
  Enter: 4,
  Leave: 5,
  SecondaryDown: 6,
} as const;
export type ViewPointerEventKind = (typeof ViewPointerEventKind)[keyof typeof ViewPointerEventKind];

export const ViewStateValue = {
  Unsupported: 0,
  NotApplicable: 1,
  Inactive: 2,
  Active: 3,
} as const;
export type ViewStateValue = (typeof ViewStateValue)[keyof typeof ViewStateValue];

export const TextViewSubmitMode = {
  Newline: 0,
  Return: 1,
  CommandReturn: 2,
} as const;
export type TextViewSubmitMode = (typeof TextViewSubmitMode)[keyof typeof TextViewSubmitMode];

export const ViewFrameStage = {
  None: 0,
  LayoutCommitted: 1,
  Painted: 2,
  Presented: 3,
  Capturable: 4,
} as const;
export type ViewFrameStage = (typeof ViewFrameStage)[keyof typeof ViewFrameStage];

export const ViewFrameNotificationStatus = {
  None: 0,
  Completed: 1,
  Coalesced: 2,
  WindowHidden: 3,
  WindowMinimized: 4,
  WindowClosed: 5,
  ViewDetached: 6,
  Unsupported: 7,
  Unavailable: 8,
} as const;
export type ViewFrameNotificationStatus = (typeof ViewFrameNotificationStatus)[keyof typeof ViewFrameNotificationStatus];

export interface TextRange {
  start: number;
  length: number;
}

export interface TextMeasureOptions {
  fontFamily: string;
  fontSize: number;
  fontWeight: number;
  italic: boolean;
  maxWidth: number;
  lineLimit: number;
  lineSpacing: number;
  tracking: number;
  truncationMode: TextTruncationMode;
}

export interface FontMetricsOptions {
  fontFamily: string;
  fontSize: number;
  fontWeight: number;
  italic: boolean;
}

export interface FontMetrics {
  valid: boolean;
  isFallback: boolean;
  resolvedFamily: string;
  fontSize: number;
  ascent: number;
  descent: number;
  leading: number;
  lineHeight: number;
  capHeight: number;
  xHeight: number;
}

export interface ViewFrameUpdate {
  viewId: ViewId;
  frame: Rectangle;
}

export interface TextRun {
  text: string;
  fontFamily: string;
  fontSize: number;
  fontWeight: number;
  italic: boolean;
  underline: boolean;
  strikethrough: boolean;
  hasForeground: boolean;
  foreground: Color;
  tracking: number;
  linkIndex: number;
}

export interface TextLayoutOptions {
  fontFamily: string;
  fontSize: number;
  fontWeight: number;
  italic: boolean;
  maxWidth: number;
  lineLimit: number;
  lineHeight: number;
  lineSpacing: number;
  tracking: number;
  scaleFactor: number;
  textAlignment: TextAlignment;
}

export interface TextLayoutMetrics {
  valid: boolean;
  backend: ViewBackend;
  scaleFactor: number;
  size: Size;
  lineCount: number;
  firstBaseline: number;
  lastBaseline: number;
  logicalBounds: Rectangle;
  inkBounds: Rectangle;
  contentInsets: EdgeInsets;
  clipMargins: EdgeInsets;
}

export interface TextMetrics {
  valid: boolean;
  backend: ViewBackend;
  inkSource: TextInkMetricsSource;
  hasInk: boolean;
  isTruncated: boolean;
  lineCount: number;
  firstBaseline: number;
  lastBaseline: number;
  layoutBounds: Rectangle;
  inkBounds: Rectangle;
  clippedInkBounds: Rectangle;
  inkOverhang: EdgeInsets;
  safetyMargin: EdgeInsets;
  measuredSize: Size;
}

export interface ViewTextDiagnostics {
  isTextControl: boolean;
  available: boolean;
  isSecure: boolean;
  requestedFontFamily: string;
  hasActualFontFamily: boolean;
  actualFontFamily: string;
  hasFontFallback: boolean;
  isFontFallback: boolean;
  hasActualFontWeight: boolean;
  actualFontWeight: number;
  hasActualFontSize: boolean;
  actualFontSize: number;
  hasLineCount: boolean;
  lineCount: number;
  hasBaselines: boolean;
  firstBaseline: number;
  lastBaseline: number;
  hasInkBounds: boolean;
  inkBounds: Rectangle;
  hasLayoutBounds: boolean;
  layoutBounds: Rectangle;
  hasTruncation: boolean;
  isTruncated: boolean;
}

export interface ViewDiagnostics {
  valid: boolean;
  mounted: boolean;
  isVisible: boolean;
  viewId: ViewId;
  requestedBackend: ViewBackend;
  actualBackend: ViewBackend;
  backendFellBack: boolean;
  backendName: string;
  hasWindowScaleFactor: boolean;
  windowScaleFactor: number;
  hasRequestedFrame: boolean;
  requestedFrame: Rectangle;
  hasActualFrame: boolean;
  actualFrame: Rectangle;
  hasBoundsInRoot: boolean;
  boundsInRoot: Rectangle;
  hasVisibleBounds: boolean;
  visibleBoundsInRoot: Rectangle;
  hasScreenBounds: boolean;
  screenBounds: Rectangle;
  hasVisibleScreenBounds: boolean;
  visibleScreenBounds: Rectangle;
  clippedByParent: boolean;
  hasParentClipBounds: boolean;
  parentClipBoundsInRoot: Rectangle;
  insideScrollViewport: boolean;
  scrollViewportDepth: number;
  clippedByScrollViewport: boolean;
  hasScrollViewportBounds: boolean;
  scrollViewportBoundsInRoot: Rectangle;
  hasContentOverflow: boolean;
  clippedBySelfOverflow: boolean;
  overflowsHorizontally: boolean;
  overflowsVertically: boolean;
  text: ViewTextDiagnostics;
}

export interface ControlMeasureOptions {
  kind: ControlKind;
  text: string;
  fontFamily: string;
  fontSize: number;
  fontWeight: number;
  italic: boolean;
  checked: boolean;
  selectedIndex: number;
}

export interface ControlMeasureResult {
  valid: boolean;
  backend: ViewBackend;
  naturalSize: Size;
  hasMinimumSize: boolean;
  minimumSize: Size;
  hasContentInsets: boolean;
  contentInsets: EdgeInsets;
  hasBaseline: boolean;
  baselineFromTop: number;
  scaleFactor: number;
}

export interface ViewInteractionState {
  hovered: ViewStateValue;
  pressed: ViewStateValue;
  disabled: ViewStateValue;
  focused: ViewStateValue;
  windowFocused: ViewStateValue;
  checked: ViewStateValue;
  selected: ViewStateValue;
}

export type ViewEvent =
  | { type: "focused"; viewId: ViewId }
  | { type: "blurred"; viewId: ViewId }
  | { type: "interactionStateChanged"; viewId: ViewId; state: ViewInteractionState }
  | { type: "buttonClicked"; viewId: ViewId }
  | { type: "textFieldChanged"; viewId: ViewId; text: string | null }
  | { type: "textFieldSubmitted"; viewId: ViewId }
  | { type: "updating"; viewId: ViewId }
  | { type: "resized"; viewId: ViewId; newSize: Size }
  | { type: "pointer"; viewId: ViewId; kind: ViewPointerEventKind; rootX: number; rootY: number; modifiers: number; clickCount: number }
  | { type: "scroll"; viewId: ViewId; rootX: number; rootY: number; deltaX: number; deltaY: number; modifiers: number }
  | { type: "key"; viewId: ViewId; keyCode: number; keyDown: boolean; modifiers: number; characters: string | null; request: EventRequest | null }
  | { type: "textViewChanged"; viewId: ViewId; text: string | null }
  | { type: "textViewSubmitted"; viewId: ViewId }
  | { type: "textViewContentHeightChanged"; viewId: ViewId; contentHeight: number }
  | { type: "textViewPasteRequested"; viewId: ViewId; request: EventRequest | null }
  | { type: "frameNotification"; viewId: ViewId; updateId: number; presentedUpdateId: number; backend: ViewBackend; requestedStage: ViewFrameStage; reachedStage: ViewFrameStage; status: ViewFrameNotificationStatus }
  | { type: "mouseEntered"; viewId: ViewId }
  | { type: "mouseExited"; viewId: ViewId };

/** A native View, held through an owned handle. */
export class View extends NativeObject {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned ? native.native_view_free : undefined);
  }

  static create(): View | null {
    const handle: bigint = native.native_view_create();
    return handle ? new View(handle) : null;
  }

  static createWithNativeView(nativeView: bigint): View | null {
    const handle: bigint = native.native_view_create_with_native_view(nativeView);
    return handle ? new View(handle) : null;
  }

  static isSupported(): boolean {
    return native.native_view_is_supported();
  }

  static isBackendSupported(backend: ViewBackend): boolean {
    return native.native_view_is_backend_supported(backend);
  }

  static setDefaultBackend(backend: ViewBackend): boolean {
    return native.native_view_set_default_backend(backend);
  }

  static getDefaultBackend(): ViewBackend {
    return native.native_view_get_default_backend();
  }

  static getBackendFeatureSupport(backend: ViewBackend, feature: ViewFeature): ViewFeatureSupport {
    return native.native_view_get_backend_feature_support(backend, feature);
  }

  static beginUpdates(): void {
    native.native_view_begin_updates();
  }

  static endUpdates(redraw: boolean): void {
    native.native_view_end_updates(redraw);
  }

  static isUpdating(): boolean {
    return native.native_view_is_updating();
  }

  static setFrames(updates: ViewFrameUpdate[]): void {
    native.native_view_set_frames(updates);
  }

  static measureText(text: string, options: TextMeasureOptions): Size {
    return native.native_view_measure_text(text, options);
  }

  static measureTextMetrics(text: string, options: TextMeasureOptions): TextMetrics {
    return native.native_view_measure_text_metrics(text, options);
  }

  static measureFontMetrics(options: FontMetricsOptions): FontMetrics {
    return native.native_view_measure_font_metrics(options);
  }

  static measureTextLayout(text: string, options: TextLayoutOptions): TextLayoutMetrics {
    return native.native_view_measure_text_layout(text, options);
  }

  static measureTextRunsLayout(runs: TextRun[], options: TextLayoutOptions): TextLayoutMetrics {
    return native.native_view_measure_text_runs_layout(runs, options);
  }

  static measureControl(options: ControlMeasureOptions, items: string[], window: Window | null): ControlMeasureResult {
    return native.native_view_measure_control(options, items, window?.nativeHandle ?? 0n);
  }

  static releaseControlMeasureResources(): void {
    native.native_view_release_control_measure_resources();
  }

  requestUpdate(): boolean {
    return native.native_view_request_update(this.nativeHandle);
  }

  cancelUpdate(): void {
    native.native_view_cancel_update(this.nativeHandle);
  }

  get isUpdatePending(): boolean {
    return native.native_view_is_update_pending(this.nativeHandle);
  }

  get guaranteedFrameStage(): ViewFrameStage {
    return native.native_view_get_guaranteed_frame_stage(this.nativeHandle);
  }

  requestFrameNotification(requiredStage: ViewFrameStage): number {
    return native.native_view_request_frame_notification(this.nativeHandle, requiredStage);
  }

  cancelFrameNotification(updateId: number): boolean {
    return native.native_view_cancel_frame_notification(this.nativeHandle, updateId);
  }

  cancelAllFrameNotifications(): void {
    native.native_view_cancel_all_frame_notifications(this.nativeHandle);
  }

  get hasPendingFrameNotifications(): boolean {
    return native.native_view_has_pending_frame_notifications(this.nativeHandle);
  }

  get id(): ViewId {
    return native.native_view_get_id(this.nativeHandle);
  }

  get backend(): ViewBackend {
    return native.native_view_get_backend(this.nativeHandle);
  }

  getFeatureSupport(feature: ViewFeature): ViewFeatureSupport {
    return native.native_view_get_feature_support(this.nativeHandle, feature);
  }

  addSubview(subview: View | null): void {
    native.native_view_add_subview(this.nativeHandle, subview?.nativeHandle ?? 0n);
  }

  insertSubview(index: number, subview: View | null): void {
    native.native_view_insert_subview(this.nativeHandle, index, subview?.nativeHandle ?? 0n);
  }

  removeSubview(subview: View | null): boolean {
    return native.native_view_remove_subview(this.nativeHandle, subview?.nativeHandle ?? 0n);
  }

  removeSubviewAt(index: number): boolean {
    return native.native_view_remove_subview_at(this.nativeHandle, index);
  }

  clearSubviews(): void {
    native.native_view_clear_subviews(this.nativeHandle);
  }

  get subviewCount(): number {
    return native.native_view_get_subview_count(this.nativeHandle);
  }

  getSubviewAt(index: number): View | null {
    return wrapHandle(View, native.native_view_get_subview_at(this.nativeHandle, index));
  }

  get subviews(): View[] {
    return (native.native_view_get_subviews(this.nativeHandle) as bigint[]).map((handle) => new View(handle));
  }

  get parent(): View | null {
    return wrapHandle(View, native.native_view_get_parent(this.nativeHandle));
  }

  get window(): Window | null {
    return wrapHandle(Window, native.native_view_get_window(this.nativeHandle));
  }

  setFrame(frame: Rectangle): void {
    native.native_view_set_frame(this.nativeHandle, frame);
  }

  get frame(): Rectangle {
    return native.native_view_get_frame(this.nativeHandle);
  }

  get boundsInRoot(): Rectangle {
    return native.native_view_get_bounds_in_root(this.nativeHandle);
  }

  get diagnostics(): ViewDiagnostics {
    return native.native_view_get_diagnostics(this.nativeHandle);
  }

  setPreferredSize(size: Size): void {
    native.native_view_set_preferred_size(this.nativeHandle, size);
  }

  get preferredSize(): Size {
    return native.native_view_get_preferred_size(this.nativeHandle);
  }

  get intrinsicSize(): Size {
    return native.native_view_get_intrinsic_size(this.nativeHandle);
  }

  setFlex(flex: number): void {
    native.native_view_set_flex(this.nativeHandle, flex);
  }

  get flex(): number {
    return native.native_view_get_flex(this.nativeHandle);
  }

  setAlignment(alignment: ViewAlignment): void {
    native.native_view_set_alignment(this.nativeHandle, alignment);
  }

  get alignment(): ViewAlignment {
    return native.native_view_get_alignment(this.nativeHandle);
  }

  setLayout(layout: ViewLayout): void {
    native.native_view_set_layout(this.nativeHandle, layout);
  }

  get layout(): ViewLayout {
    return native.native_view_get_layout(this.nativeHandle);
  }

  setSpacing(spacing: number): void {
    native.native_view_set_spacing(this.nativeHandle, spacing);
  }

  get spacing(): number {
    return native.native_view_get_spacing(this.nativeHandle);
  }

  setPadding(padding: EdgeInsets): void {
    native.native_view_set_padding(this.nativeHandle, padding);
  }

  get padding(): EdgeInsets {
    return native.native_view_get_padding(this.nativeHandle);
  }

  setVisible(isVisible: boolean): void {
    native.native_view_set_visible(this.nativeHandle, isVisible);
  }

  get isVisible(): boolean {
    return native.native_view_is_visible(this.nativeHandle);
  }

  setEnabled(isEnabled: boolean): void {
    native.native_view_set_enabled(this.nativeHandle, isEnabled);
  }

  get isEnabled(): boolean {
    return native.native_view_is_enabled(this.nativeHandle);
  }

  setBackgroundColor(color: Color): void {
    native.native_view_set_background_color(this.nativeHandle, color);
  }

  get backgroundColor(): Color {
    return native.native_view_get_background_color(this.nativeHandle);
  }

  setBorder(color: Color, width: number): void {
    native.native_view_set_border(this.nativeHandle, color, width);
  }

  get borderColor(): Color {
    return native.native_view_get_border_color(this.nativeHandle);
  }

  get borderWidth(): number {
    return native.native_view_get_border_width(this.nativeHandle);
  }

  setCornerRadius(radius: number): void {
    native.native_view_set_corner_radius(this.nativeHandle, radius);
  }

  get cornerRadius(): number {
    return native.native_view_get_corner_radius(this.nativeHandle);
  }

  setOpacity(opacity: number): void {
    native.native_view_set_opacity(this.nativeHandle, opacity);
  }

  get opacity(): number {
    return native.native_view_get_opacity(this.nativeHandle);
  }

  setClipToBounds(isClipToBounds: boolean): void {
    native.native_view_set_clip_to_bounds(this.nativeHandle, isClipToBounds);
  }

  get isClipToBounds(): boolean {
    return native.native_view_is_clip_to_bounds(this.nativeHandle);
  }

  setHitTestVisible(isHitTestVisible: boolean): void {
    native.native_view_set_hit_test_visible(this.nativeHandle, isHitTestVisible);
  }

  get isHitTestVisible(): boolean {
    return native.native_view_is_hit_test_visible(this.nativeHandle);
  }

  setInactiveHoverEnabled(isInactiveHoverEnabled: boolean): void {
    native.native_view_set_inactive_hover_enabled(this.nativeHandle, isInactiveHoverEnabled);
  }

  get isInactiveHoverEnabled(): boolean {
    return native.native_view_is_inactive_hover_enabled(this.nativeHandle);
  }

  setShadow(color: Color, radius: number, offsetX: number, offsetY: number): void {
    native.native_view_set_shadow(this.nativeHandle, color, radius, offsetX, offsetY);
  }

  clearShadow(): void {
    native.native_view_clear_shadow(this.nativeHandle);
  }

  get hasShadow(): boolean {
    return native.native_view_has_shadow(this.nativeHandle);
  }

  setTransform(scaleX: number, scaleY: number, rotationDegrees: number): void {
    native.native_view_set_transform(this.nativeHandle, scaleX, scaleY, rotationDegrees);
  }

  resetTransform(): void {
    native.native_view_reset_transform(this.nativeHandle);
  }

  setTooltip(tooltip: string | null): void {
    native.native_view_set_tooltip(this.nativeHandle, tooltip);
  }

  get tooltip(): string | null {
    return native.native_view_get_tooltip(this.nativeHandle);
  }

  setCursor(cursor: ViewCursor): void {
    native.native_view_set_cursor(this.nativeHandle, cursor);
  }

  get cursor(): ViewCursor {
    return native.native_view_get_cursor(this.nativeHandle);
  }

  setAccessibilityLabel(label: string | null): void {
    native.native_view_set_accessibility_label(this.nativeHandle, label);
  }

  get accessibilityLabel(): string | null {
    return native.native_view_get_accessibility_label(this.nativeHandle);
  }

  focus(): void {
    native.native_view_focus(this.nativeHandle);
  }

  blur(): void {
    native.native_view_blur(this.nativeHandle);
  }

  get isFocused(): boolean {
    return native.native_view_is_focused(this.nativeHandle);
  }

  get interactionState(): ViewInteractionState {
    return native.native_view_get_interaction_state(this.nativeHandle);
  }

  /** The platform object behind this handle, as an address. */
  get nativeObject(): bigint {
    return native.native_view_get_native_object(this.nativeHandle);
  }

  /** Receives events on the JS thread. Borrowed objects stay valid until the returned Promise settles. */
  addListener(listener: (event: ViewEvent) => void | Promise<void>): number {
    return native.native_view_add_listener(this.nativeHandle, (event: Record<string, unknown>, delivery: bigint) =>
      deliverEvent(delivery, () => {
        if (typeof event.request === "bigint") {
          event.request = event.request ? new EventRequest(event.request, false) : null;
        }
        if (typeof event.request === "bigint") {
          event.request = event.request ? new EventRequest(event.request, false) : null;
        }
        return event as unknown as ViewEvent;
      }, listener));
  }

  /** Unregisters a listener; returns false if the id is unknown. */
  removeListener(listenerId: number): boolean {
    return native.native_view_remove_listener(this.nativeHandle, listenerId);
  }
}

/** A native Label, held through an owned handle. */
export class Label extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(text: string = ""): Label | null {
    const handle: bigint = native.native_label_create(text);
    return handle ? new Label(handle) : null;
  }

  setText(text: string): void {
    native.native_label_set_text(this.nativeHandle, text);
  }

  get text(): string {
    return native.native_label_get_text(this.nativeHandle);
  }

  setTextColor(color: Color): void {
    native.native_label_set_text_color(this.nativeHandle, color);
  }

  get textColor(): Color {
    return native.native_label_get_text_color(this.nativeHandle);
  }

  setFontSize(size: number): void {
    native.native_label_set_font_size(this.nativeHandle, size);
  }

  get fontSize(): number {
    return native.native_label_get_font_size(this.nativeHandle);
  }

  setFontFamily(family: string | null): void {
    native.native_label_set_font_family(this.nativeHandle, family);
  }

  get fontFamily(): string | null {
    return native.native_label_get_font_family(this.nativeHandle);
  }

  setFontWeight(weight: number): void {
    native.native_label_set_font_weight(this.nativeHandle, weight);
  }

  get fontWeight(): number {
    return native.native_label_get_font_weight(this.nativeHandle);
  }

  setTextAlignment(alignment: TextAlignment): void {
    native.native_label_set_text_alignment(this.nativeHandle, alignment);
  }

  get textAlignment(): TextAlignment {
    return native.native_label_get_text_alignment(this.nativeHandle);
  }

  setTextVerticalAlignment(alignment: TextVerticalAlignment): void {
    native.native_label_set_text_vertical_alignment(this.nativeHandle, alignment);
  }

  get textVerticalAlignment(): TextVerticalAlignment {
    return native.native_label_get_text_vertical_alignment(this.nativeHandle);
  }

  get textLayoutMetrics(): TextLayoutMetrics {
    return native.native_label_get_text_layout_metrics(this.nativeHandle);
  }

  setLineLimit(limit: number): void {
    native.native_label_set_line_limit(this.nativeHandle, limit);
  }

  get lineLimit(): number {
    return native.native_label_get_line_limit(this.nativeHandle);
  }

  setTruncationMode(mode: TextTruncationMode): void {
    native.native_label_set_truncation_mode(this.nativeHandle, mode);
  }

  get truncationMode(): TextTruncationMode {
    return native.native_label_get_truncation_mode(this.nativeHandle);
  }

  setLineHeight(height: number): void {
    native.native_label_set_line_height(this.nativeHandle, height);
  }

  get lineHeight(): number {
    return native.native_label_get_line_height(this.nativeHandle);
  }

  setLineSpacing(spacing: number): void {
    native.native_label_set_line_spacing(this.nativeHandle, spacing);
  }

  get lineSpacing(): number {
    return native.native_label_get_line_spacing(this.nativeHandle);
  }

  setTracking(tracking: number): void {
    native.native_label_set_tracking(this.nativeHandle, tracking);
  }

  get tracking(): number {
    return native.native_label_get_tracking(this.nativeHandle);
  }

  setTextRuns(runs: TextRun[]): void {
    native.native_label_set_text_runs(this.nativeHandle, runs);
  }

  clearTextRuns(): void {
    native.native_label_clear_text_runs(this.nativeHandle);
  }
}

/** A native Button, held through an owned handle. */
export class Button extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(text: string = ""): Button | null {
    const handle: bigint = native.native_button_create(text);
    return handle ? new Button(handle) : null;
  }

  setText(text: string): void {
    native.native_button_set_text(this.nativeHandle, text);
  }

  get text(): string {
    return native.native_button_get_text(this.nativeHandle);
  }

  setFontSize(size: number): void {
    native.native_button_set_font_size(this.nativeHandle, size);
  }

  get fontSize(): number {
    return native.native_button_get_font_size(this.nativeHandle);
  }

  setFontFamily(family: string | null): void {
    native.native_button_set_font_family(this.nativeHandle, family);
  }

  get fontFamily(): string | null {
    return native.native_button_get_font_family(this.nativeHandle);
  }

  setFontWeight(weight: number): void {
    native.native_button_set_font_weight(this.nativeHandle, weight);
  }

  get fontWeight(): number {
    return native.native_button_get_font_weight(this.nativeHandle);
  }
}

/** A native TextField, held through an owned handle. */
export class TextField extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(text: string = ""): TextField | null {
    const handle: bigint = native.native_text_field_create(text);
    return handle ? new TextField(handle) : null;
  }

  setText(text: string): void {
    native.native_text_field_set_text(this.nativeHandle, text);
  }

  get text(): string {
    return native.native_text_field_get_text(this.nativeHandle);
  }

  setTextColor(color: Color): void {
    native.native_text_field_set_text_color(this.nativeHandle, color);
  }

  get textColor(): Color {
    return native.native_text_field_get_text_color(this.nativeHandle);
  }

  setFontSize(size: number): void {
    native.native_text_field_set_font_size(this.nativeHandle, size);
  }

  get fontSize(): number {
    return native.native_text_field_get_font_size(this.nativeHandle);
  }

  setFontFamily(family: string | null): void {
    native.native_text_field_set_font_family(this.nativeHandle, family);
  }

  get fontFamily(): string | null {
    return native.native_text_field_get_font_family(this.nativeHandle);
  }

  setFontWeight(weight: number): void {
    native.native_text_field_set_font_weight(this.nativeHandle, weight);
  }

  get fontWeight(): number {
    return native.native_text_field_get_font_weight(this.nativeHandle);
  }

  setTextAlignment(alignment: TextAlignment): void {
    native.native_text_field_set_text_alignment(this.nativeHandle, alignment);
  }

  get textAlignment(): TextAlignment {
    return native.native_text_field_get_text_alignment(this.nativeHandle);
  }

  setPlaceholder(placeholder: string | null): void {
    native.native_text_field_set_placeholder(this.nativeHandle, placeholder);
  }

  get placeholder(): string | null {
    return native.native_text_field_get_placeholder(this.nativeHandle);
  }

  setEditable(isEditable: boolean): void {
    native.native_text_field_set_editable(this.nativeHandle, isEditable);
  }

  get isEditable(): boolean {
    return native.native_text_field_is_editable(this.nativeHandle);
  }

  setSecure(isSecure: boolean): void {
    native.native_text_field_set_secure(this.nativeHandle, isSecure);
  }

  get isSecure(): boolean {
    return native.native_text_field_is_secure(this.nativeHandle);
  }

  setMultiline(isMultiline: boolean): void {
    native.native_text_field_set_multiline(this.nativeHandle, isMultiline);
  }

  get isMultiline(): boolean {
    return native.native_text_field_is_multiline(this.nativeHandle);
  }

  setBordered(isBordered: boolean): void {
    native.native_text_field_set_bordered(this.nativeHandle, isBordered);
  }

  get isBordered(): boolean {
    return native.native_text_field_is_bordered(this.nativeHandle);
  }

  setSelection(range: TextRange): void {
    native.native_text_field_set_selection(this.nativeHandle, range);
  }

  get selection(): TextRange {
    return native.native_text_field_get_selection(this.nativeHandle);
  }

  get isComposing(): boolean {
    return native.native_text_field_is_composing(this.nativeHandle);
  }
}

/** A native TextView, held through an owned handle. */
export class TextView extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(text: string = ""): TextView | null {
    const handle: bigint = native.native_text_view_create(text);
    return handle ? new TextView(handle) : null;
  }

  setText(text: string): void {
    native.native_text_view_set_text(this.nativeHandle, text);
  }

  get text(): string {
    return native.native_text_view_get_text(this.nativeHandle);
  }

  setEditable(isEditable: boolean): void {
    native.native_text_view_set_editable(this.nativeHandle, isEditable);
  }

  get isEditable(): boolean {
    return native.native_text_view_is_editable(this.nativeHandle);
  }

  setSelectable(isSelectable: boolean): void {
    native.native_text_view_set_selectable(this.nativeHandle, isSelectable);
  }

  get isSelectable(): boolean {
    return native.native_text_view_is_selectable(this.nativeHandle);
  }

  setFontSize(fontSize: number): void {
    native.native_text_view_set_font_size(this.nativeHandle, fontSize);
  }

  get fontSize(): number {
    return native.native_text_view_get_font_size(this.nativeHandle);
  }

  setLineHeight(lineHeight: number): void {
    native.native_text_view_set_line_height(this.nativeHandle, lineHeight);
  }

  get lineHeight(): number {
    return native.native_text_view_get_line_height(this.nativeHandle);
  }

  setSelectionColor(selectionColor: Color): void {
    native.native_text_view_set_selection_color(this.nativeHandle, selectionColor);
  }

  get selectionColor(): Color {
    return native.native_text_view_get_selection_color(this.nativeHandle);
  }

  setPlaceholder(placeholder: string | null): void {
    native.native_text_view_set_placeholder(this.nativeHandle, placeholder);
  }

  get placeholder(): string | null {
    return native.native_text_view_get_placeholder(this.nativeHandle);
  }

  setPlaceholderColor(placeholderColor: Color): void {
    native.native_text_view_set_placeholder_color(this.nativeHandle, placeholderColor);
  }

  get placeholderColor(): Color {
    return native.native_text_view_get_placeholder_color(this.nativeHandle);
  }

  setPlaceholderWrapped(isPlaceholderWrapped: boolean): void {
    native.native_text_view_set_placeholder_wrapped(this.nativeHandle, isPlaceholderWrapped);
  }

  get isPlaceholderWrapped(): boolean {
    return native.native_text_view_is_placeholder_wrapped(this.nativeHandle);
  }

  setSubmitMode(submitMode: TextViewSubmitMode): void {
    native.native_text_view_set_submit_mode(this.nativeHandle, submitMode);
  }

  get submitMode(): TextViewSubmitMode {
    return native.native_text_view_get_submit_mode(this.nativeHandle);
  }

  setAccessibilityIdentifier(accessibilityIdentifier: string | null): void {
    native.native_text_view_set_accessibility_identifier(this.nativeHandle, accessibilityIdentifier);
  }

  get accessibilityIdentifier(): string | null {
    return native.native_text_view_get_accessibility_identifier(this.nativeHandle);
  }

  get isComposing(): boolean {
    return native.native_text_view_is_composing(this.nativeHandle);
  }

  selectAll(): void {
    native.native_text_view_select_all(this.nativeHandle);
  }

  get contentHeight(): number {
    return native.native_text_view_get_content_height(this.nativeHandle);
  }
}

/** A native ImageView, held through an owned handle. */
export class ImageView extends View {
  /** Wraps a raw handle; an owned one is released on `dispose()` or collection. */
  constructor(handle: bigint, owned = true) {
    super(handle, owned);
  }

  static override create(): ImageView | null {
    const handle: bigint = native.native_image_view_create();
    return handle ? new ImageView(handle) : null;
  }

  setImage(image: Image | null): void {
    native.native_image_view_set_image(this.nativeHandle, image?.nativeHandle ?? 0n);
  }

  get image(): Image | null {
    return wrapHandle(Image, native.native_image_view_get_image(this.nativeHandle));
  }
}
