//
// Copyright (c) 2026 Yolla Calls International OÜ
// Author: Sergei Popov
// SPDX-License-Identifier: MIT
//
// Part of the Yolla Voice example app; see the LICENSE file in the example's folder.
//

import SwiftUI

struct LogsView: View {
    @EnvironmentObject private var logs: LogStore
    @State private var sharing = false
    private var visible: [LogEntry] { logs.entries }

    var body: some View {
        NavigationView {
            ScrollViewReader { proxy in
                List(visible) { entry in
                    VStack(alignment: .leading, spacing: 2) {
                        Text(entry.date.formatted(date: .omitted, time: .standard))
                            .font(.caption2).foregroundStyle(.secondary)
                        Text(entry.message).font(.system(.caption, design: .monospaced)).textSelection(.enabled)
                    }
                    .id(entry.id)
                }
                .listStyle(.plain)
                .onChange(of: visible.last?.id) { _ in
                    if let last = visible.last { proxy.scrollTo(last.id, anchor: .bottom) }
                }
            }
            .overlay {
                if visible.isEmpty {
                    EmptyStateView(
                        title: "No events yet",
                        systemImage: "doc.text",
                        description:
                            "The app's own events appear here. The SDK's log is sent to the platform, not shown in the app."
                    )
                }
            }
            .navigationTitle("Logs")
            .toolbar {
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Button {
                        sharing = true
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                    }
                    Button(role: .destructive) {
                        logs.clear()
                    } label: {
                        Image(systemName: "trash")
                    }
                }
            }
            .sheet(isPresented: $sharing) { ActivityView(items: [logs.exportText]) }
        }
        .navigationViewStyle(.stack)
    }
}
