//
//  Weather.swift
//  WeatherApp
//
//  Created by Harsh Ranjan on 22/06/26.
//

import Foundation
import SwiftUI

struct Weather {
    let temperature: Double
    let condition: Condition
    let city: String
    
    var tempCel: Double {
        temperature*9/5 - 459.67
    }
    
    func formattedTemperature(celsius: Bool) -> String {
        if celsius {
            return "\(Int(tempCel))°C"
        } else {
            return "\(Int(temperature))°F"
        }
    }
    
    
    enum Condition : String, CaseIterable {
        case Sunny, Cloudy, Rainy
        
        var conditionIcon : String {
            switch self {
            case .Sunny:
                return "sun.max.fill"
            case .Cloudy:
                return "cloud.fill"
            case .Rainy:
                return "cloud.rain.fill"
            }
        }
        
        var conditionColor : Color {
            switch self {
            case .Sunny:
                return .yellow
            case .Cloudy:
                return .gray
            case .Rainy:
                return .blue
            }
        }
        
    }
}

extension Weather.Condition {
    static func from(code: Int) -> Weather.Condition {
        switch code {
        case 0:        return .Sunny
        case 1, 2, 3:  return .Cloudy
        default:       return .Rainy
        }
    }
}

