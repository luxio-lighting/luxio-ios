import XCTest

final class MemoryUsageTests: XCTestCase {
    @MainActor func testDeviceMemoryBreakdown() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-luxio.simulator.enabled", "NO"]
        app.launchEnvironment["LUXIO_UI_TEST_ADDRESS"] = "127.0.0.1:8097/memory"
        app.launch()
        XCTAssertTrue(app.buttons["Library test"].waitForExistence(timeout: 15)); app.buttons["Library test"].tap()
        app.buttons["Luxio settings"].tap()
        let bar = app.descendants(matching: .any)["memory-usage-bar"].firstMatch
        for _ in 0..<12 where !bar.isHittable { app.swipeUp() }
        XCTAssertTrue(bar.isHittable); XCTAssertEqual(bar.value as? String, "88 percent used")
        for index in 0..<12 { XCTAssertTrue(app.descendants(matching: .any)["memory-legend-\(index)"].firstMatch.exists) }
        let total = app.descendants(matching: .any)["memory-total"].firstMatch
        for _ in 0..<3 where !total.isHittable { app.swipeUp(velocity: .slow) }
        XCTAssertTrue(total.isHittable)
        app.coordinate(withNormalizedOffset: CGVector(dx: 0.9, dy: 0.85)).press(forDuration: 0.05, thenDragTo: app.coordinate(withNormalizedOffset: CGVector(dx: 0.9, dy: 0.45)))
        let screenshot = XCTAttachment(screenshot: app.screenshot()); screenshot.name = "Memory Usage"; screenshot.lifetime = .keepAlways; add(screenshot)
    }

    @MainActor func testLegacyMemoryDoesNotInventUsage() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-luxio.simulator.enabled", "NO"]
        app.launchEnvironment["LUXIO_UI_TEST_ADDRESS"] = "127.0.0.1:8097/settings"
        app.launch()
        XCTAssertTrue(app.buttons["Library test"].waitForExistence(timeout: 15)); app.buttons["Library test"].tap()
        app.buttons["Luxio settings"].tap()
        let notice = app.staticTexts["memory-update-required"]
        for _ in 0..<12 where !notice.isHittable { app.swipeUp() }
        XCTAssertTrue(notice.isHittable)
        XCTAssertTrue(app.staticTexts["Free RAM"].exists)
        XCTAssertFalse(app.descendants(matching: .any)["memory-usage-bar"].firstMatch.exists)
    }

    @MainActor func testSimulatorMemoryPreview() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-luxio.simulator.enabled", "NO"]
        app.launchEnvironment["LUXIO_UI_TEST_ADDRESS"] = "127.0.0.1:8097/unreachable"
        app.launch()
        XCTAssertTrue(app.buttons["Try the Simulator"].waitForExistence(timeout: 15)); app.buttons["Try the Simulator"].tap()
        XCTAssertTrue(app.segmentedControls["Light mode"].waitForExistence(timeout: 5))
        app.buttons["Luxio settings"].tap()
        let preview = app.staticTexts["Simulator preview"]
        for _ in 0..<4 where !preview.isHittable { app.swipeUp() }
        XCTAssertTrue(preview.isHittable)
        XCTAssertTrue(app.descendants(matching: .any)["memory-legend-0"].firstMatch.exists)
    }
}
