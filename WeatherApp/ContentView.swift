//
//  ContentView.swift
//  WeatherApp
//
//  Created by Harsh Ranjan on 22/06/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isCelsius = false

    var temperature: String {
        isCelsius ? "22°C" : "72°F"
    }

    var body: some View {
        VStack(spacing: 20) {
            TemperatureView(
                temp: temperature,
                condition: "Sunny",
                city: "London"
            )
            
            UnitToggleView(isCelsius: $isCelsius)
        }
        .padding()
        
    }
}
#Preview {
    ContentView()
}
