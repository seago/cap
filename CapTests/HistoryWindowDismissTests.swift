import AppKit
import Testing
@testable import Cap

@MainActor
private func makeTemporaryHistoryStore() -> (HistoryStore, URL) {
    let root = FileManager.default.temporaryDirectory
        .appendingPathComponent("cap-history-dismiss-\(UUID().uuidString)", isDirectory: true)
    return (HistoryStore(rootURL: root), root)
}

@MainActor
@Test func historyWindowCanBeDismissedForCaptureAndReopened() throws {
    let (store, root) = makeTemporaryHistoryStore()
    defer { try? FileManager.default.removeItem(at: root) }

    let controller = HistoryWindowController(store: store)
    let window = try #require(controller.window)
    controller.present()
    #expect(window.isVisible)

    controller.dismissForCapture()
    #expect(!window.isVisible)

    // 复用同一个窗口重新打开（历史窗口是单例）。
    controller.present()
    #expect(window.isVisible)
    #expect(controller.window === window)

    controller.dismissForCapture()
    #expect(!window.isVisible)
}

@MainActor
@Test func dismissForCaptureOnHiddenWindowIsSafe() throws {
    let (store, root) = makeTemporaryHistoryStore()
    defer { try? FileManager.default.removeItem(at: root) }

    let controller = HistoryWindowController(store: store)
    // 没打开过时调用也不应崩溃。
    controller.dismissForCapture()
    #expect(controller.window?.isVisible == false)
}
