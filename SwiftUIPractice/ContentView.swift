//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI

struct ContentView: View {
    @State private var name: String = ""
    @State private var friends : [String] = []
    var body: some View {
        VStack{
            TextField("Enter name",text:$name).textFieldStyle(.roundedBorder).onSubmit {
                friends.append(name)
                name = ""
            }
            List(friends,id: \.self){
                friend in Text(friend)
            }
            Spacer()
        }.padding()
    }
}

#Preview {// this mac row generated ui code macros this macoross generated ui
    ContentView()
}
