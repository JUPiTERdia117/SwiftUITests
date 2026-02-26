//
//  DiceView.swift
//  YetAnother
//
//  Created by Diana Jupiter Monroy Salazar on 2/20/26.
//

import SwiftUI

struct DiceView: View {
    @State private var numberOfPips: Int = 1
    
    
    var body: some View {
        VStack {
            Image(systemName: "die.face.\(numberOfPips).fill")
                .resizable()
                .frame(maxWidth: 100, maxHeight: 100)
                .aspectRatio(1, contentMode: .fit)
                .foregroundStyle(.black, .white)
            /*
            Button("Roll"){
                withAnimation {
                    numberOfPips = Int.random(in: 1...6)
                }
            }
            .foregroundStyle(.primary)
            .buttonStyle(.bordered)*/
        }
    }
}


#Preview {
    DiceView()
}

