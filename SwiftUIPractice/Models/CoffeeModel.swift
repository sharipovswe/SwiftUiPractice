//
//  CoffeeModel.swift
//  SwiftUIPractice
//
//  Created by Sharif on 10/12/26.
//

import Foundation
import Combine
@MainActor
class CoffeeModel: ObservableObject {
    let webservice: Webservice
    @Published private(set) var orders: [Order] = []
    init(webservice: Webservice, orders: [Order]) {
        self.webservice = webservice
    }
    func populateOrders() async throws {
        orders = try await webservice.getOrders()
    }
}

