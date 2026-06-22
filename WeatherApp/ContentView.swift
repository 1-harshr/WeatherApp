//
//  ContentView.swift
//  WeatherApp
//
//  Created by Harsh Ranjan on 22/06/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isCelsius = false
    @State private var weather = Weather.init(temperature: 22, condition: .Sunny, city: "London")

    

    var body: some View {
        VStack(spacing: 20) {
            TemperatureView(
                temp: weather.formattedTemperature(celsius: isCelsius),
                condition: weather.condition,
                city: weather.city
            )
            
            UnitToggleView(isCelsius: $isCelsius)
        }
        .padding()
        
    }
}
#Preview {
    ContentView()
}
