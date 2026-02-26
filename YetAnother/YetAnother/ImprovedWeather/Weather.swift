//
//  Weather.swift
//  YetAnother
//
//  Created by Diana Jupiter Monroy Salazar on 2/19/26.
//

import SwiftUI

struct Weather: View {
    let day: String
    let high: Int;let low: Int
    let isRainy: Bool
    
    var iconName: String{
        if(!isRainy){
            return "sun.max.fill"
        }else{
            return "cloud.rain.fill"
        }
    }
    
    var iconColor: Color {
            if isRainy {
                return Color.blue
            } else {
                return Color.yellow
            }
    }
    var body: some View {
        VStack {
            Text(day)
                .font(Font.headline)
            Image(systemName: iconName)
                .foregroundStyle(iconColor)
                .font(Font.largeTitle)
                .padding(5)
            Text("High: \(high)")
                .fontWeight(Font.Weight.semibold)
            Text("Low: \(low)")
                .fontWeight(Font.Weight.medium)
                .foregroundStyle(Color.secondary)
        }
        .padding(.horizontal, 9)
    }
}

#Preview {
    Weather(day: "lune", high: 10, low: 1, isRainy: true)
}
