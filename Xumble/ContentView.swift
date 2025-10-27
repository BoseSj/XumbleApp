//
//  ContentView.swift
//  Xumble
//
//  Created by Santosh on 27/10/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab {
                NavigationStack {
                    BuildInfoVw()
                        .navigationTitle("Build Info")
                }
            } label: {
                Label("Build Info", systemImage: "ellipsis")
            }
            
            if [.dev, .qa].contains(where: { GlobalSettings.environment == $0 }) {
                Tab  {
                    NavigationStack {
                        DebugLogVw()
                            .navigationTitle("Debug Info")
                    }
                } label: {
                    Label("Debug Log", systemImage: "ladybug")
                }
            }
        }
    }
}
