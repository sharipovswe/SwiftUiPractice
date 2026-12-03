//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI

struct ContentView: View {
    @State private var search: String = ""
    @State private var friends: [String] = [
        "John", "Mary", "Steven", "Stave", "Jerry",
    ]
    @State private var filterFriends: [String] = []
    var body: some View {
        VStack {

            List( filterFriends, id: \.self) {
                friend in Text(friend)
            }.listStyle(.plain).searchable(text:$search).onChange(of:search){
                if search.isEmpty{
                    filterFriends = friends
                } else {
                    filterFriends = friends.filter{$0.contains(search)}
                }
            }
            Spacer()
        }.padding().onAppear(perform: {
            filterFriends = friends
        }).navigationTitle("Friends")
    }
}

#Preview {  // this mac row generated ui code macros this macoross generated ui
    NavigationStack {
        ContentView()
    }
}
