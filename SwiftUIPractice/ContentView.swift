//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import Observation
import SwiftUI

// Pre ios 17
@Observable
class AppState {
    var isOn: Bool = false
}

struct LightBublbView: View {
    @Environment(AppState.self) private var appState: AppState
    var body: some View {
        @Bindable var appState = appState
        Image(systemName: appState.isOn ? "lightbulb.fill" : "lightbulb").font(
            .largeTitle
        ).foregroundStyle(appState.isOn ? .yellow : .black)
        Toggle("isOn",isOn: $appState.isOn)
        /* Button("Toggle") {
              appState.isOn.toggle()
          }*/
    }
}

struct LightRoomView: View {
    var body: some View {
        LightBublbView()
    }
}

struct ContentView: View {
    @Environment(AppState.self) private var appState: AppState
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
    ContentView().environment(AppState())
}
