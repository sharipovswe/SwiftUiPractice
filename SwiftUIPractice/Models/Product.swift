//
//  Product.swift
//  SwiftUIPractice
//
//  Created by Sharif on 04/12/26.
//

import Foundation
import Combine

struct Product: Decodable,Identifiable{
    let id: Int
    let title: String
    let price: Double
}
