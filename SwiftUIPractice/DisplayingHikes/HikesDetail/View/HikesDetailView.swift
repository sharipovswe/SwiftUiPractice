//
//  HikesDetailView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 01/12/26.
//

import SwiftUI

struct HikesDetailView: View {
    let hike: Hikes
    @State private var zommed: Bool = false
    var body: some View {
        VStack {
            Image(hike.photo).resizable().aspectRatio(contentMode:zommed ? .fill : .fit).onTapGesture {
                withAnimation{
                    zommed.toggle()
                }
            }
            Text(hike.name).font(.title)
            Text("\(hike.miles.formatted())\tmiles")
            Spacer()
        }.navigationTitle(hike.name)
    }
}
#Preview {
    NavigationStack {
        HikesDetailView(
            hike: Hikes(name: "Salomonbery Trail", photo: "sal", miles: 6),
        )
    }
}
