//
//  SwiftUIPracticeApp.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI

@main
struct SwiftUIPracticeApp: App {
    @State private var appState = AppState()
    var body: some Scene {
        WindowGroup {
            ContentView().environment(appState)
        }
    }
}
