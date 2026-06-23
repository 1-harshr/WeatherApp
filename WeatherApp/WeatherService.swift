//
//  WeatherService.swift
//  WeatherApp
//
//  Created by Harsh Ranjan on 22/06/26.
//

import Foundation

struct WeatherService {
    func fetchWeather(latitude: Double, longitude: Double) async throws -> WeatherResponse {
        var components = URLComponents(string: "https://api.open-meteo.com/v1/forecast")!
        
        components.queryItems = [
                    URLQueryItem(name: "latitude",    value: "\(latitude)"),
                    URLQueryItem(name: "longitude",   value: "\(longitude)"),
                    URLQueryItem(name: "current",     value: "temperature_2m,weathercode"),
                    URLQueryItem(name: "temperature_unit", value: "fahrenheit"),
                ]
        let (data, response) = try await URLSession.shared.data(from: components.url!)
        
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw WeatherError.badResponse
        }

        let decoder = JSONDecoder()
        return try decoder.decode(WeatherResponse.self, from: data)
    }
}

enum WeatherError: Error {
    case badResponse
}
