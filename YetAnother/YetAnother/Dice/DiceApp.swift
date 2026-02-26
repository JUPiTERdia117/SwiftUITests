//
//  DiceApp.swift
//  YetAnother
//
//  Created by Diana Jupiter Monroy Salazar on 2/20/26.
//

import SwiftUI

struct DiceApp: View {
    @State private var numberOfDice: Int = 1
    @Environment(\.colorScheme) var colorSchem
    @State private var dices: [DiceView] = []
    
    var body: some View {
        VStack {
            Text("Dice Roller ÒwÓ")
            .font(.largeTitle.lowercaseSmallCaps())
                    
            HStack {
                ForEach(1...numberOfDice, id: \.description) { _ in
                    DiceView()
                }
                
            }
            //.border(.white)
            Button("Roll"){
                withAnimation {
                    numberOfPips = Int.random(in: 1...6)
                }
            }
            .foregroundStyle(.primary)
            .buttonStyle(.bordered)
            
            HStack {
                Button("Remove Dice", systemImage: "minus.circle.fill"){
                    withAnimation {
                        numberOfDice -= 1
                    }
                }
                .disabled(numberOfDice == 1)
                
                
                
                
                Button("Add Dice", systemImage: "plus.circle.fill"){
                    withAnimation() {
                        numberOfDice += 1
                    }
                }
                .disabled(numberOfDice == 5)
                
            }
            .labelStyle(.iconOnly)
            .font(.title)
            .foregroundStyle(.primary)
            
            
                
            
            
        }
        .padding()
        .tint(.primary)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.red)
        
    }
        
}

#Preview {
    DiceApp()
}
