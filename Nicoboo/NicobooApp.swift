//
//  NicobooApp.swift
//  Nicoboo
//
//  Created by Tina Jiang on 11/6/25.
//

import SwiftUI

@main
struct NicobooApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
    }
}
