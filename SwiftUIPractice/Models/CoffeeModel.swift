//
//  CoffeeModel.swift
//  SwiftUIPractice
//
//  Created by Sharif on 10/12/26.
//

import Combine
import Foundation

@MainActor
class CoffeeModel: ObservableObject {
    let webservice: Webservice
    @Published private(set) var orders: [Order] = []
    init(webservice: Webservice, orders _: [Order]) {
        self.webservice = webservice
    }

    func populateOrders() async throws {
        orders = try await webservice.getOrders()
    }
}
