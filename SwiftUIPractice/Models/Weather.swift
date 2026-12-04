//
//  Weather.swift
//  SwiftUIPractice
//
//  Created by Sharif on 03/12/26.
//
import Foundation
struct WeatherResponse: Decodable {
    let main: Weather
}
struct Weather: Decodable{
    let temp: Double
}
