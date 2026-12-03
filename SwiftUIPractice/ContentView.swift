//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI

struct LightBublbView: View {
    @Binding var isOn: Bool
    var body: some View {
        Image(systemName: isOn ? "lightbulb.fill" : "lightbulb").font(
            .largeTitle
        ).foregroundStyle(isOn ? .yellow : .black)
        Button("Toggle") {
            isOn.toggle()
        }
    }
}

struct ContentView: View {
    @State private var isLightOn: Bool = false
    var body: some View {
        VStack {
            LightBublbView(isOn: $isLightOn)
        }.padding().frame(maxWidth: .infinity, maxHeight: .infinity).background(
            isLightOn ? .black : .white
        )
    }
}

#Preview {
    ContentView()
}
