//
//  WebService.swift
//  SwiftUIPractice
//
//  Created by Sharif on 04/12/26.
//
import Foundation
enum NetWorkError: Error {
    case badUrl
    case badRequest
    case decodingError
}
class WebService{
    func getProducts() async throws -> [ Product]{
        guard let  url = URL(string: "https://fakestoreapi.com/products") else {
            throw NetWorkError.badUrl
        }
        let (data,response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NetWorkError.badRequest
        }
       
        guard let products = try? JSONDecoder().decode([Product].self, from: data)else {
            throw NetWorkError.decodingError
        }
        return products
    }
}
