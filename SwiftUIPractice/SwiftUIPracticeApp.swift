//
//  SwiftUIPracticeApp.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI

@main
struct SwiftUIPracticeApp: App {
    @StateObject private var model: CoffeeModel
    init() {
        var config = Configuration()

        let webservice = Webservice(baseURL: config.environment.baseURL)
        _model = StateObject(
            wrappedValue: CoffeeModel(webservice: webservice, orders: [])
        )
    }

    var body: some Scene {
        WindowGroup {
            ContentView().environmentObject(model)
        }
    }
}
