//
//  TemperatureView.swift
//  WeatherApp
//
//  Created by Harsh Ranjan on 22/06/26.
//

import SwiftUI

struct TemperatureView: View {
    let temp: String
    let condition: String
    let city: String
    
    
    var body: some View {
        VStack(spacing: 20) {
            Text(city)
                .font(.largeTitle)
                .fontWeight(.semibold)
            
            Text(temp)
                .font(.system(size: 80, weight: .thin))
                .animation(.easeInOut, value: temp)
            
            Image(systemName: conditionIcon)
                .font(.system(size: 60))
                .foregroundStyle(conditionColor)
            
            Text(condition)
                .font(.title2)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
    
    var conditionIcon : String {
        switch condition {
        case "Sunny":
            return "sun.max.fill"
        case "Cloudy":
            return "cloud.fill"
        case "Rainy":
            return "cloud.rain.fill"
        default:
            return "questionmark"
        }
    }
    
    var conditionColor : Color {
        switch condition {
        case "Sunny":
            return .yellow
        case "Cloudy":
            return .gray
        case "Rainy":
            return .blue
        default:
            return .gray
        }
    }
}

#Preview {
    TemperatureView(temp: "20", condition: "Rainy", city: "London"
    )
}
