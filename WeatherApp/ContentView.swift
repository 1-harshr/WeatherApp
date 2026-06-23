//
//  ContentView.swift
//  WeatherApp
//
//  Created by Harsh Ranjan on 22/06/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isCelsius = false
    @State private var weather: Weather? = nil
    @State private var isLoading: Bool = false
    @State private var error: String? = nil

    private let weatherService = WeatherService()

    var body: some View {
        VStack(spacing: 20) {
            if isLoading {
                ProgressView("Loading")
            } else if let error {
                Text(error)
                    .font(Font.body.bold())
                    .foregroundColor(.red)
            } else if let weather {

                TemperatureView(
                    temp: weather.formattedTemperature(celsius: isCelsius),
                    condition: weather.condition,
                    city: weather.city
                )

                UnitToggleView(isCelsius: $isCelsius)
            }
        }
        .padding()
        .task {
            await loadWeather()
        }

    }

    private func loadWeather() async {
        isLoading = true
        error = nil

        do {
            weather = try await weatherService.fetchWeather(
                latitude: 59.335,
                longitude: 18.0649
            ).toWeather(city: "London")
        } catch {
            self.error = "Failed to fetch Weather"
        }
        
        isLoading = false
    }
}


#Preview {
    ContentView()
}
