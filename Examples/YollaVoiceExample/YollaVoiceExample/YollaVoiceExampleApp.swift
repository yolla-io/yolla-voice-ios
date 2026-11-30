//
// Copyright (c) 2026 Yolla Calls International OÜ
// Author: Sergei Popov
// SPDX-License-Identifier: MIT
//
// Part of the Yolla Voice example app; see the LICENSE file in the example's folder.
//

import SwiftUI

@main
struct YollaVoiceExampleApp: App {
    @StateObject private var appModel = AppModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appModel)
                // The log and the history publish their own changes: the views that show them observe them directly.
                .environmentObject(appModel.logs)
                .environmentObject(appModel.history)
        }
    }
}
