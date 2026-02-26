//
//  MoodView.swift
//  ProcessSim
//
//  Created by Diana Jupiter Monroy Salazar on 1/23/26.
//

import SwiftUI

struct MoodView: View {
    @Binding var value: String
     private let emojis = ["😢", "😴", "😁", "😡","😐"]
     
     var body: some View {
         VStack() {
             Text("What's your mood?")
                 .foregroundColor(.darkBrown)
                 .font(.headline)
                 .frame(maxWidth: .infinity, alignment: .center)
                 .padding(.top)
                 .border(.black, width: 2)
            
             HStack {
                 ForEach(emojis, id: \.self) { emoji in
                     Button {
                         value = emoji
                     }
                     
                     label: {
                         VStack {
                             Text(emoji)
                                 .font(.system(size: 35))
                                 .frame(maxWidth: .infinity, alignment: .center)
                                 .padding(.bottom)
                             
                             Image(systemName: value == emoji ? "circle.fill" : "circle")
                                 .font(.system(size: 16))
                                 .foregroundColor(.darkBrown)
                              
                         }
                     }
                 }
             }
             .frame(maxHeight: 90, alignment: .center)
             .border(.darkBrown, width: 3)
         }
         .frame(minHeight: 100, maxHeight: 200)
         .padding()
         .border(.black, width: 3)
     }
}

#Preview {
    @State var mood = "😴"
    return MoodView(value: $mood)
}
