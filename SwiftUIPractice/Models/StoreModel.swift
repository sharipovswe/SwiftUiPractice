//
//  StoreModel.swift
//  SwiftUIPractice
//
//  Created by Sharif on 04/12/26.
//
import Foundation
import Combine

@MainActor
class StoreModel: ObservableObject {
    let webservice: Webservice
    @Published var products: [Product] = []
    init(webserive: Webservice, products: [Product]) {
        self.webservice = webserive
    }
    func populateProducts() async throws {
        products = try await webservice.getProducts()
    }
}
