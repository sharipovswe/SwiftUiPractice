//
//  MeasurmentFormatter.swift
//  SwiftUIPractice
//
//  Created by Sharif on 04/12/26.
//
import Foundation

extension MeasurementFormatter {
    static func temperature(value: Double) -> String {
        let numberFormatter = NumberFormatter()
        numberFormatter.maximumFractionDigits = 0
        let formatter = MeasurementFormatter()
        formatter.numberFormatter = numberFormatter
        let temp = Measurement(value: value, unit: UnitTemperature.kelvin)
        return formatter.string(from: temp)
    }
}
