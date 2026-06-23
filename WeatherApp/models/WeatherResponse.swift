//
//  WeatherResponse.swift
//  WeatherApp
//
//  Created by Harsh Ranjan on 22/06/26.
//

import Foundation

struct WeatherResponse: Decodable {
    let current: CurrentWeather

    struct CurrentWeather: Decodable {
        let temperature2m: Double
        let weathercode: Int

        enum CodingKeys: String, CodingKey {
            case temperature2m = "temperature_2m"
            case weathercode
        }
    }
}

extension WeatherResponse {
    func toWeather(city: String) -> Weather {
        Weather(
            temperature: self.current.temperature2m,
            condition: Weather.Condition.from(code: self.current.weathercode),
            city: city
        )
    }
}
