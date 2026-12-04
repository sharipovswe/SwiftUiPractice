//
//  ProductListViewModel.swift
//  SwiftUIPractice
//
//  Created by Sharif on 04/12/26.
//

import Combine
import Foundation

class ProductListViewModel: ObservableObject {
    let webservice: WebService
    @Published var products: [ProductViewModel] = []
    init(webservice: WebService) {
        self.webservice = webservice
    }
    func populateProducts() async {
        do {
            let products = try await webservice.getProducts()
            self.products = products.map(ProductViewModel.init)
        } catch {
            print(error)
        }
    }
}

struct ProductViewModel: Identifiable {
    private var product: Product
    init(product: Product) {
        self.product = product
    }
    var id: Int {
        product.id
    }
    var title: String {
        product.title
    }
    var price: Double {
        product.price
    }
}
