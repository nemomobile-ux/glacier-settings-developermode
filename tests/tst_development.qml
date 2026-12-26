// SPDX-License-Identifier: LGPL-2.0-or-later
import QtQuick
import QtTest
import Nemo.Controls
import org.glacier.developermode

// The developer mode page loads and its switch sets DeveloperMode.enabled (mock)
TestCase {
    id: testCase
    name: "DevelopmentPage"
    when: windowShown
    width: 360
    height: 720

    Component {
        id: windowComponent
        ApplicationWindow {}
    }

    function cleanup() {
        DeveloperModeState.enabled = false
    }

    function findItem(item, accept) {
        if (accept(item)) {
            return item
        }
        for (let i = 0; i < item.children.length; ++i) {
            const found = findItem(item.children[i], accept)
            if (found) {
                return found
            }
        }
        return null
    }

    function test_enableSwitch() {
        const window = createTemporaryObject(windowComponent, testCase, {width: testCase.width, height: testCase.height})
        window.visible = true
        const page = window.pageStack.push(Qt.resolvedUrl("../plugin/development.qml"))
        verify(page, "development.qml loaded")
        tryVerify(function() { return !window.pageStack.busy }, 5000)
        const check = findItem(page, function(item) { return item.text === "Enable" && item.checked !== undefined })
        verify(check, "enable switch")
        compare(check.width, check.parent.width)
        verify(check.height > 0)
        verify(!check.checked)
        waitForRendering(page)

        mouseClick(check)
        verify(check.checked)
        compare(DeveloperModeState.enabled, true)
        mouseClick(check)
        verify(!check.checked)
        compare(DeveloperModeState.enabled, false)
    }
}
