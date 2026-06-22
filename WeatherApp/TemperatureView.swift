//
//  TemperatureView.swift
//  WeatherApp
//
//  Created by Harsh Ranjan on 22/06/26.
//

import SwiftUI

struct TemperatureView: View {
    let temp: String
    let condition: Weather.Condition
    let city: String
    
    
    var body: some View {
        VStack(spacing: 20) {
            Text(city)
                .font(.largeTitle)
                .fontWeight(.semibold)
            
            Text(temp)
                .font(.system(size: 80, weight: .thin))
                .animation(.easeInOut, value: temp)
            
            Image(systemName: condition.conditionIcon)
                .font(.system(size: 60))
                .foregroundStyle(condition.conditionColor)
            
            Text(condition.rawValue)
                .font(.title2)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    TemperatureView(temp: "20", condition: .Cloudy, city: "London"
    )
}
