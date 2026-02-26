//
//  WForecast.swift
//  YetAnother
//
//  Created by Diana Jupiter Monroy Salazar on 2/19/26.
//

import SwiftUI

struct WForecast: View {
    var body: some View {
        ZStack {
            /*
            Image("Clima")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()*/
            VStack {
                Text("El pronóstico del clima:3")
                    .font(.largeTitle)
                Spacer()
                ScrollView (.horizontal, showsIndicators: false){
                    HStack{
                        Weather(day: "Lun", high: 20, low: 10, isRainy: true)
                        Weather(day: "Mar", high: 20, low: 10, isRainy: true)
                        Weather(day: "Mier", high: 20, low: 10, isRainy: false)
                        Weather(day: "Jue", high: 20, low: 10, isRainy: false)
                        Weather(day: "Vie", high: 20, low: 10, isRainy: true)
                        Weather(day: "Sab", high: 20, low: 10, isRainy: false)
                        Weather(day: "Dom", high: 20, low: 10, isRainy: true)
                    }
                }
                .padding(12) // espacio interior para que el vidrio se note
                .glassEffect(.clear.tint(.blue.opacity(0.3)), in: .rect(cornerRadius: 16))
                .padding(.horizontal)
                Spacer()
            }
            .background(Image("Clima"))
            
            //Rectangle().frame(maxHeight: 200).foregroundColor(.gray).opacity(0.3)
            
        }
       
    }
    
}

#Preview {
    WForecast()
}
