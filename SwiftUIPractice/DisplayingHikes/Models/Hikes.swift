//
//  Hikes.swift
//  SwiftUIPractice
//
//  Created by Sharif on 30/11/26.
//
import Foundation

class Hikes: Identifiable, Hashable {
let id = UUID()
let name: String
let photo: String
let miles: Double
init(name: String, photo: String, miles: Double) {
    self.name = name
    self.photo = photo
    self.miles = miles
}

static func == (lhs: Hikes, rhs: Hikes) -> Bool {
    lhs.id == rhs.id
}

func hash(into hasher: inout Hasher) {
    hasher.combine(id)
    }
}
