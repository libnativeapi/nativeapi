import Foundation
import XCTest

@testable import NativeAPI

#if !NATIVEAPI_EXCLUDE_MESSAGE_DIALOG && !NATIVEAPI_EXCLUDE_APPLICATION
final class MessageDialogConvenienceTests: XCTestCase {
  private final class FakeMessageDialog: MessageDialogAsyncPresenting, @unchecked Sendable {
    var result: MessageDialogResult = .none
    var setParentWindowCalls = 0
    var configuredButtons: (primary: String, secondary: String, close: String)?
    var configuredDefaultButton: MessageDialogResult?
    var openAsyncCalls = 0
    var closeCalls = 0
    var disposeCalls = 0
    var closedAfterDispose = false
    var closedOnMainThread = false
    var events: [String] = []

    var onOpenAsync: ((@escaping (Bool) -> Void) -> Void)?
    var onClose: (() -> Bool)?

    @discardableResult
    func setParentWindow(_ window: Window?) -> Bool {
      setParentWindowCalls += 1
      return true
    }

    @discardableResult
    func setButtons(_ primary: String, secondary: String, close: String) -> Bool {
      configuredButtons = (primary, secondary, close)
      return true
    }

    @discardableResult
    func setDefaultButton(_ button: MessageDialogResult) -> Bool {
      configuredDefaultButton = button
      return true
    }

    func openAsync(_ callback: @escaping (Bool) -> Void) {
      openAsyncCalls += 1
      events.append("openAsync")
      onOpenAsync?(callback)
    }

    @discardableResult
    func close() -> Bool {
      closeCalls += 1
      closedOnMainThread = Thread.isMainThread
      if disposeCalls > 0 {
        closedAfterDispose = true
      }
      events.append("close")
      return onClose?() ?? true
    }

    func dispose() {
      disposeCalls += 1
      events.append("dispose")
    }
  }

  func testPublicSignaturesPreserved() {
    let confirmFn: @MainActor (String, String, String, String, Bool) async -> Bool =
      MessageDialog.confirm(title:message:confirmLabel:cancelLabel:destructive:)
    let showAlertFn: @MainActor (String, String) -> Void =
      MessageDialog.showAlert(title:message:)
    XCTAssertNotNil(confirmFn as Any)
    XCTAssertNotNil(showAlertFn as Any)
  }

  @MainActor
  func testConfirmPrimaryOnlyAcceptanceAndConfiguration() async {
    let cases: [(presented: Bool, result: MessageDialogResult, destructive: Bool, expected: Bool)] = [
      (true, .primary, false, true),
      (true, .primary, true, true),
      (true, .secondary, false, false),
      (true, .close, false, false),
      (true, .none, false, false),
      (false, .primary, false, false),
    ]

    for testCase in cases {
      let fake = FakeMessageDialog()
      fake.onOpenAsync = { [weak fake] callback in
        fake?.result = testCase.result
        Task { @MainActor in
          callback(testCase.presented)
        }
      }

      let accepted = await MessageDialog.confirm(
        title: "Delete",
        message: "Are you sure?",
        confirmLabel: "Delete",
        cancelLabel: "Cancel",
        destructive: testCase.destructive,
        makeDialog: { _, _ in fake },
        primaryWindow: { nil }
      )

      XCTAssertEqual(accepted, testCase.expected)
      XCTAssertEqual(fake.setParentWindowCalls, 1)
      XCTAssertEqual(fake.configuredButtons?.primary, "Delete")
      XCTAssertEqual(fake.configuredButtons?.secondary, "")
      XCTAssertEqual(fake.configuredButtons?.close, "Cancel")
      XCTAssertEqual(
        fake.configuredDefaultButton,
        testCase.destructive ? .close : .primary
      )
      XCTAssertEqual(fake.openAsyncCalls, 1)
      XCTAssertEqual(fake.closeCalls, 0)
      XCTAssertEqual(fake.disposeCalls, 1)
      XCTAssertFalse(fake.closedAfterDispose)
    }
  }

  @MainActor
  func testConfirmReturnsFalseWhenCreateFails() async {
    let accepted = await MessageDialog.confirm(
      title: "Title",
      message: "Message",
      confirmLabel: "OK",
      cancelLabel: "Cancel",
      makeDialog: { _, _ in nil },
      primaryWindow: { nil }
    )
    XCTAssertFalse(accepted)
  }

  @MainActor
  func testConfirmHandlesSynchronousAndRepeatedCallbacks() async {
    let fake = FakeMessageDialog()
    fake.onOpenAsync = { [weak fake] callback in
      fake?.result = .primary
      callback(true)
      // Repeated invocations must be ignored without crashing.
      callback(false)
      callback(true)
    }

    let accepted = await MessageDialog.confirm(
      title: "Confirm",
      message: "Sync callback",
      confirmLabel: "OK",
      cancelLabel: "Cancel",
      makeDialog: { _, _ in fake },
      primaryWindow: { nil }
    )

    XCTAssertTrue(accepted)
    XCTAssertEqual(fake.openAsyncCalls, 1)
    XCTAssertEqual(fake.closeCalls, 0)
    XCTAssertEqual(fake.disposeCalls, 1)
  }

  @MainActor
  func testConfirmPreCancelledTaskDoesNotOpenDialog() async {
    let fake = FakeMessageDialog()
    fake.onOpenAsync = { callback in
      callback(true)
    }

    let task = Task { @MainActor () -> Bool in
      withUnsafeCurrentTask { $0?.cancel() }
      return await MessageDialog.confirm(
        title: "Pre-cancelled",
        message: "Should not open",
        confirmLabel: "OK",
        cancelLabel: "Cancel",
        makeDialog: { _, _ in fake },
        primaryWindow: { nil }
      )
    }

    let accepted = await task.value
    XCTAssertFalse(accepted)
    XCTAssertEqual(fake.openAsyncCalls, 0)
    XCTAssertEqual(fake.closeCalls, 0)
    XCTAssertEqual(fake.disposeCalls, 1)
  }

  @MainActor
  func testConfirmCancellationClosesOnMainActorBeforeDisposeAndIgnoresLateCallback() async {
    let fake = FakeMessageDialog()
    var pendingCallback: ((Bool) -> Void)?
    let opened = expectation(description: "openAsync called")

    fake.onOpenAsync = { callback in
      pendingCallback = callback
      opened.fulfill()
    }

    let task = Task { @MainActor () -> Bool in
      await MessageDialog.confirm(
        title: "Pending",
        message: "Will cancel",
        confirmLabel: "OK",
        cancelLabel: "Cancel",
        makeDialog: { _, _ in fake },
        primaryWindow: { nil }
      )
    }

    await fulfillment(of: [opened], timeout: 1.0)
    task.cancel()

    let accepted = await task.value
    XCTAssertFalse(accepted)
    XCTAssertEqual(fake.openAsyncCalls, 1)
    XCTAssertEqual(fake.closeCalls, 1)
    XCTAssertTrue(fake.closedOnMainThread)
    XCTAssertEqual(fake.disposeCalls, 1)
    XCTAssertFalse(fake.closedAfterDispose)
    XCTAssertEqual(fake.events, ["openAsync", "close", "dispose"])

    // Late native callback after cancellation/disposal must be a safe no-op.
    fake.result = .primary
    pendingCallback?(true)
    pendingCallback?(false)
    XCTAssertEqual(fake.closeCalls, 1)
    XCTAssertEqual(fake.disposeCalls, 1)
  }

  @MainActor
  func testConfirmCancellationWhenCloseInvokesCallbackSynchronously() async {
    let fake = FakeMessageDialog()
    var pendingCallback: ((Bool) -> Void)?
    let opened = expectation(description: "openAsync called")

    fake.onOpenAsync = { callback in
      pendingCallback = callback
      opened.fulfill()
    }
    fake.onClose = { [weak fake] in
      fake?.result = .primary
      pendingCallback?(true)
      return true
    }

    let task = Task { @MainActor () -> Bool in
      await MessageDialog.confirm(
        title: "Sync close",
        message: "Close invokes callback",
        confirmLabel: "OK",
        cancelLabel: "Cancel",
        makeDialog: { _, _ in fake },
        primaryWindow: { nil }
      )
    }

    await fulfillment(of: [opened], timeout: 1.0)
    task.cancel()

    let accepted = await task.value
    XCTAssertFalse(accepted)
    XCTAssertEqual(fake.closeCalls, 1)
    XCTAssertEqual(fake.disposeCalls, 1)
    XCTAssertFalse(fake.closedAfterDispose)
    XCTAssertEqual(fake.events, ["openAsync", "close", "dispose"])
  }

  @MainActor
  func testDelayedCancellationAfterCompletionDoesNotCloseDisposedDialog() async {
    let fake = FakeMessageDialog()
    var pendingCallback: ((Bool) -> Void)?
    let opened = expectation(description: "openAsync called")

    fake.onOpenAsync = { callback in
      pendingCallback = callback
      opened.fulfill()
    }

    let task = Task { @MainActor () -> Bool in
      await MessageDialog.confirm(
        title: "Complete then cancel",
        message: "Should not close disposed dialog",
        confirmLabel: "OK",
        cancelLabel: "Cancel",
        makeDialog: { _, _ in fake },
        primaryWindow: { nil }
      )
    }

    await fulfillment(of: [opened], timeout: 1.0)
    fake.result = .primary
    pendingCallback?(true)
    task.cancel()

    let accepted = await task.value
    // Allow any queued MainActor cancellation task to drain.
    await Task.yield()

    XCTAssertTrue(accepted)
    XCTAssertEqual(fake.closeCalls, 0)
    XCTAssertEqual(fake.disposeCalls, 1)
    XCTAssertFalse(fake.closedAfterDispose)
    XCTAssertEqual(fake.events, ["openAsync", "dispose"])
  }

  @MainActor
  func testCancellationWinsOverImmediateCompletionBeforeCancelTaskRuns() async {
    let fake = FakeMessageDialog()
    var pendingCallback: ((Bool) -> Void)?
    let opened = expectation(description: "openAsync called")

    fake.onOpenAsync = { callback in
      pendingCallback = callback
      opened.fulfill()
    }

    let task = Task { @MainActor () -> Bool in
      await MessageDialog.confirm(
        title: "Cancel then complete",
        message: "Cancellation must win without closing dismissed dialog",
        confirmLabel: "OK",
        cancelLabel: "Cancel",
        makeDialog: { _, _ in fake },
        primaryWindow: { nil }
      )
    }

    await fulfillment(of: [opened], timeout: 1.0)
    fake.result = .primary
    // Trigger cancellation and immediate success completion back-to-back on
    // MainActor before yielding to the scheduled cancelOnMainActor() task.
    task.cancel()
    pendingCallback?(true)

    let accepted = await task.value
    // Allow the queued MainActor cancellation task to drain.
    await Task.yield()

    XCTAssertFalse(accepted)
    XCTAssertEqual(fake.openAsyncCalls, 1)
    XCTAssertEqual(fake.closeCalls, 0)
    XCTAssertEqual(fake.disposeCalls, 1)
    XCTAssertFalse(fake.closedAfterDispose)
    XCTAssertEqual(fake.events, ["openAsync", "dispose"])
  }

  @MainActor
  func testShowAlertOpensAndDisposesOnCompletionAndCancellation() async {
    // Normal completion
    let completedFake = FakeMessageDialog()
    let completedOpened = expectation(description: "alert opened")
    var completedCallback: ((Bool) -> Void)?
    completedFake.onOpenAsync = { callback in
      completedCallback = callback
      completedOpened.fulfill()
    }

    let completedTask = MessageDialog.showAlertTask(
      title: "Notice",
      message: "Done",
      makeDialog: { _, _ in completedFake },
      primaryWindow: { nil }
    )

    await fulfillment(of: [completedOpened], timeout: 1.0)
    XCTAssertEqual(completedFake.disposeCalls, 0)
    completedCallback?(true)
    await completedTask.value

    XCTAssertEqual(completedFake.setParentWindowCalls, 1)
    XCTAssertEqual(completedFake.openAsyncCalls, 1)
    XCTAssertEqual(completedFake.closeCalls, 0)
    XCTAssertEqual(completedFake.disposeCalls, 1)

    // Cancellation while open
    let cancelledFake = FakeMessageDialog()
    let cancelledOpened = expectation(description: "cancelled alert opened")
    cancelledFake.onOpenAsync = { _ in
      cancelledOpened.fulfill()
    }

    let cancelledTask = MessageDialog.showAlertTask(
      title: "Notice",
      message: "Cancel me",
      makeDialog: { _, _ in cancelledFake },
      primaryWindow: { nil }
    )

    await fulfillment(of: [cancelledOpened], timeout: 1.0)
    cancelledTask.cancel()
    await cancelledTask.value

    XCTAssertEqual(cancelledFake.openAsyncCalls, 1)
    XCTAssertEqual(cancelledFake.closeCalls, 1)
    XCTAssertTrue(cancelledFake.closedOnMainThread)
    XCTAssertEqual(cancelledFake.disposeCalls, 1)
    XCTAssertFalse(cancelledFake.closedAfterDispose)
    XCTAssertEqual(cancelledFake.events, ["openAsync", "close", "dispose"])
  }
}
#endif
