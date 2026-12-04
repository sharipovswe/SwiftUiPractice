//
//  SwiftUIPracticeApp.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI

@main
struct SwiftUIPracticeApp: App {
    @StateObject private var storemodel = StoreModel(webserive: Webservice(),products: [Product(id: 0, title: "", price: 0.0)])
    var body: some Scene {
        WindowGroup {
            ContentView().environmentObject(storemodel)
        }
    }
}
