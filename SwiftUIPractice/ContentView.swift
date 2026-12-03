//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isOn : Bool = false
    var body: some View {
        VStack{
            Toggle(isOn: $isOn, label: {
                Text(isOn ? "ON" :"OFF").foregroundStyle(.white)
            }).fixedSize()
        }.frame(maxWidth: .infinity,maxHeight: .infinity).background(isOn ? .yellow : .black)
    }
}

#Preview {// this mac row generated ui code macros this macoross generated ui
    ContentView()
}
