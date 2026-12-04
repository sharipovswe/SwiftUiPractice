//
//  WeatherClient.swift
//  SwiftUIPractice
//
//  Created by Sharif on 03/12/26.
//

import Foundation

struct WeatherClient {
    func fetchWeather(location: Location) async throws -> Weather {
        let (data, response) = try await URLSession.shared.data(
            from: APIEndpoint.endpointURL(
                for: .weatherByLatLon(location.lat, location.long)
            )
        )
        guard let httpResponse = response as? HTTPURLResponse,
            httpResponse.statusCode == 200
        else {
            throw NetworkError.invalidResponse
        }
        let weatherResponse = try JSONDecoder().decode(
            WeatherResponse.self,
            from: data
        )
        return weatherResponse.main

    }
}
