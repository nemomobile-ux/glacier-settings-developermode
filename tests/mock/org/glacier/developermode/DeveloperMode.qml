// SPDX-License-Identifier: LGPL-2.0-or-later
import QtQml

QtObject {
    property bool available: true
    property bool enabled: DeveloperModeState.enabled

    onEnabledChanged: DeveloperModeState.enabled = enabled
}
