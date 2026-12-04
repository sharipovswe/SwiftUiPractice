//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import Observation
import SwiftUI

struct ContentView: View {
    @State private var city: String = ""
    @State private var isFetchVeather: Bool = false
    @State private var weather: Weather?
    let geocodingClient = GeoCodingClient()
    let weatherClient = WeatherClient()
    private func fetchingWeather() async {
        do {
            guard
                let location = try await geocodingClient.coordinateByCity(city)
            else { return }
            weather = try await weatherClient.fetchWeather(location: location)
        } catch {
            print(error)
        }
    }
    var body: some View {
        TextField("City", text: $city).textFieldStyle(.roundedBorder).onSubmit {
            isFetchVeather = true
        }.task(id: isFetchVeather) {
            if isFetchVeather {
                await fetchingWeather()
                isFetchVeather = false
                city = ""
            }
        }
        if let weather {
            Text(MeasurementFormatter.temperature(value: weather.temp)).font(.system(size: 100))
        }
        Spacer()
    }
}
#Preview {
    ContentView()
}
