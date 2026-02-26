//
//  Title.swift
//  YetAnother
//
//  Created by Diana Jupiter Monroy Salazar on 2/19/26.
//

import SwiftUI

struct Title: View {
    let title: String
    let subTitle : String?
    var body: some View {
        VStack (){
            Text(title)
                .frame(maxWidth: 300)
                .font(.largeTitle)
                .padding()
                .background {
                            RoundedRectangle(cornerRadius: 12)
                                .foregroundStyle(.yellow)
                                .opacity(0.25)
                                //.brightness(-0.4)
                        }
            Text(subTitle ?? "")
                .padding()
                .font(.headline)
        
        }
        .padding(.top, 50)
    
        //.frame(minHeight: 150, alignment: .center)
        //.border(.black, width: 2)
        
    }
}

#Preview {
    Title(title: "My title", subTitle: "My sub")
}
