import XCTest

final class BluetoothSettingsTests: XCTestCase {
    @MainActor func testWifiSaveBluetoothOffAndOn() throws {
        let app = XCUIApplication()
        app.launchEnvironment["LUXIO_UI_TEST_ADDRESS"] = "127.0.0.1:8097/bluetooth"
        app.launch()
        XCTAssertTrue(app.buttons["Library test"].waitForExistence(timeout: 15)); app.buttons["Library test"].tap()
        app.buttons["Luxio settings"].tap()
        let toggle = app.switches["settings-bluetooth-enabled"]
        for _ in 0..<8 where !toggle.isHittable { app.swipeUp() }
        XCTAssertTrue(toggle.isEnabled); XCTAssertEqual(toggle.value as? String, "1")
        toggle.coordinate(withNormalizedOffset: CGVector(dx: 0.93, dy: 0.5)).tap()
        app.navigationBars["Settings"].buttons["Save"].tap()
        XCTAssertTrue(app.buttons["Luxio settings"].waitForExistence(timeout: 5)); app.buttons["Luxio settings"].tap()
        for _ in 0..<8 where !toggle.isHittable { app.swipeUp() }
        XCTAssertEqual(toggle.value as? String, "0")
        toggle.coordinate(withNormalizedOffset: CGVector(dx: 0.93, dy: 0.5)).tap()
        app.navigationBars["Settings"].buttons["Save"].tap()
        XCTAssertTrue(app.buttons["Luxio settings"].waitForExistence(timeout: 5)); app.buttons["Luxio settings"].tap()
        for _ in 0..<8 where !toggle.isHittable { app.swipeUp() }
        XCTAssertEqual(toggle.value as? String, "1")
    }

    @MainActor func testBluetoothDisconnectConfirmation() throws {
        let app = XCUIApplication()
        app.launchEnvironment["LUXIO_UI_TEST_ADDRESS"] = "127.0.0.1:8097/bluetooth-ble"
        app.launchEnvironment["LUXIO_UI_TEST_BLUETOOTH_NAME"] = "Nearby Luxio"
        app.launch()
        let nearby = app.buttons["connect-bluetooth-ble://ui-fixture"]
        XCTAssertTrue(nearby.waitForExistence(timeout: 10)); nearby.tap()
        XCTAssertTrue(app.buttons["Luxio settings"].waitForExistence(timeout: 10)); app.buttons["Luxio settings"].tap()
        let toggle = app.switches["settings-bluetooth-enabled"]
        for _ in 0..<8 where !toggle.isHittable { app.swipeUp() }
        XCTAssertTrue(toggle.isEnabled); XCTAssertEqual(toggle.value as? String, "1")
        toggle.coordinate(withNormalizedOffset: CGVector(dx: 0.93, dy: 0.5)).tap()
        app.navigationBars["Settings"].buttons["Save"].tap()
        XCTAssertTrue(app.alerts["Disable Bluetooth?"].waitForExistence(timeout: 5))
        app.alerts.buttons["Cancel"].tap()
        XCTAssertTrue(app.navigationBars["Settings"].exists)
        app.navigationBars["Settings"].buttons["Save"].tap()
        XCTAssertTrue(app.alerts["Disable Bluetooth?"].waitForExistence(timeout: 5))
        app.alerts.buttons["Disable Bluetooth"].tap()
        XCTAssertTrue(app.buttons["Luxio settings"].waitForExistence(timeout: 5)); app.buttons["Luxio settings"].tap()
        for _ in 0..<8 where !toggle.isHittable { app.swipeUp() }
        XCTAssertEqual(toggle.value as? String, "0")
    }
}
