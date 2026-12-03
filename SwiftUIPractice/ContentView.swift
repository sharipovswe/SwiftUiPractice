//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import Combine
import SwiftUI

// Pre ios 17

class AppState: ObservableObject {
    @Published var isOn: Bool = false
}

struct LightBublbView: View {
    @EnvironmentObject private var appState: AppState
    var body: some View {
        Image(systemName: appState.isOn ? "lightbulb.fill" : "lightbulb").font(
            .largeTitle
        ).foregroundStyle(appState.isOn ? .yellow : .black)
        Button("Toggle") {
            appState.isOn.toggle()
        }
    }
}

struct LightRoomView: View {
    var body: some View {
        LightBublbView()
    }
}

struct ContentView: View {
    @EnvironmentObject private var appState: AppState
    var body: some View {
        VStack {
            LightRoomView()
        }.padding().frame(maxWidth: .infinity, maxHeight: .infinity).background(
            appState.isOn ? .black : .white
        )
    }
}

#Preview {
    // app stat injected in the hire
    ContentView().environmentObject(AppState())
}
