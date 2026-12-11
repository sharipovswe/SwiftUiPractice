//
//  Order.swift
//  SwiftUIPractice
//
//  Created by Sharif on 10/12/26.
//
import Combine
import Foundation

enum CoffeSize: String, Codable, CaseIterable {
    case small = "Small"
    case medium = "Medium"
    case large = "Large"
}

struct Order: Codable, Identifiable, Hashable {
    var id: Int?
    var name: String
    var coffeName: String
    var total: Double
    var size: CoffeSize
}
