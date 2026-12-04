//
//  Webservice.swift
//  SwiftUIPractice
//
//  Created by Sharif on 04/12/26.
//
import Foundation
import Combine

enum NetworkError: Error {
    case badUrl
    case badRequest
}
class Webservice {
    func getProducts() async throws -> [Product] {
        guard let url = URL(string: "https://fakestoreapi.com/products") else {
          throw NetworkError.badRequest
        }
        let (data,response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NetworkError.badRequest
        }
        let  products = try JSONDecoder().decode([Product].self, from: data)
        return products
    }
}
