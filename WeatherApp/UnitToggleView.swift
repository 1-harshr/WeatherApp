//
//  UnitToggleView.swift
//  WeatherApp
//
//  Created by Harsh Ranjan on 22/06/26.
//

import SwiftUI

struct UnitToggleView: View {
    @Binding var isCelsius: Bool
    
    var body: some View {
        Toggle("Toggle Celcisus", isOn: $isCelsius)
            .padding(.horizontal, 80)
    }
}

#Preview {
    UnitToggleView(isCelsius: .constant(false))
}
