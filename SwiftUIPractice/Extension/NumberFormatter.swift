//
//  NumberFormatter.swift
//  SwiftUIPractice
//
//  Created by Sharif on 04/12/26.
//
import Foundation

extension NumberFormatter {
    static var currency: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        return formatter
    }
}
