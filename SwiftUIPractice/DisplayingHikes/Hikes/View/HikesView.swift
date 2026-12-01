//
//  HikesView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 30/11/26.
//
import SwiftUI

struct HikesView: View {
    let hikest = [
        Hikes(name: "Salomonbery Trail", photo: "sal", miles: 6),
        Hikes(name: "Tom,Dick,and harry Mountain", photo: "tom", miles: 5.9),
        Hikes(name: "Tamanvas Fall", photo: "tam", miles: 5),
    ]

    var body: some View {
        NavigationStack {
            List(hikest) {
                hike in
                NavigationLink(value: hike) {
                    HikeCellView(hike: hike)
                }
                //for:Hikes.self bu navigation type buyerda hikes type list bilan bir xil bolganligi uchun navigate qiladi
            }.navigationTitle("Hikes").navigationDestination(for: Hikes.self) {
                hike in HikesDetailView(hike: hike)
            }
        }
    }
}
#Preview {
    HikesView()
}
struct HikeCellView: View {
    let hike: Hikes
    var body: some View {
        HStack(spacing: 10) {
            Image(hike.photo).resizable().aspectRatio(contentMode: .fit)
                .cornerRadius(15).frame(width: 80, height: 80)
            Text(hike.name)
        }
    }
}
