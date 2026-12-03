//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI

struct ContentView: View {
    @State private var count : Int = 0
    var body: some View {
        Text("\(count)").font(.largeTitle)
        Button("Increment"){
            count += 1
        }
    }
}

#Preview {// this mac row generated ui code macros this macoross generated ui
    ContentView()
}
