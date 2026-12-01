//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ScrollView {
            AsyncImage(url: URL(string: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTGoiGKECa--1qI_0Fopqy6SfcPG-kHcHhJeDT8C-52Hhxbf_igea8UgHk&s=10")) { image in
                image
                    .resizable()
                    .scaledToFit() // Optional: prevents distortion
            } placeholder: {
                Text("Downloading...")
            }
            Image("costarica").resizable().aspectRatio(contentMode: .fit).clipShape(RoundedRectangle(cornerRadius: 25,style: .continuous))
       
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!,I'm John doe").foregroundStyle(.green).fontWeight(.bold).padding([.top,.bottom],40)// this view modifaier
        }
        .padding()
    }
}

#Preview {// this mac row generated ui code macros this macoross generated ui
    ContentView()
}
