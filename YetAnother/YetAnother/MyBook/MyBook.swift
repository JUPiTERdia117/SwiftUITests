//
//  MyBook.swift
//  YetAnother
//
//  Created by Diana Jupiter Monroy Salazar on 2/19/26.
//

import SwiftUI

struct MyBook: View {
    var body: some View {
        TabView {
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            Page(text: "Mi texto wuuuuuuu", myTitle: "El comienzo", mySubTitle: "P1")
            Page(text: "Mi texto wuuuuuuu2", myTitle: "La continuacion", mySubTitle: "Sigue")
            Page(text: """
                 Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam quis rhoncus velit, eu pellentesque lorem. In libero nisl, pharetra tincidunt ligula vitae, egestas laoreet enim. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Morbi pharetra luctus luctus. Fusce turpis nisl, feugiat sed augue at, vehicula fermentum lectus. Nullam vitae metus eget felis rutrum aliquet placerat vitae massa. Donec fringilla est velit, id elementum neque molestie vel. Nam mattis faucibus facilisis. Nulla purus neque, fringilla finibus suscipit vitae, facilisis vel enim. Sed ut orci iaculis, viverra metus auctor, dignissim ipsum. Cras in eleifend est. Integer imperdiet malesuada nunc non imperdiet.
                 
                 Proin ullamcorper, felis at feugiat imperdiet, libero nulla interdum lacus, id gravida quam lacus non sapien. Aenean lobortis augue felis, vitae facilisis mi vestibulum non. Nam sit amet semper arcu, dapibus cursus purus. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent dignissim nibh lectus, in vestibulum sem pulvinar vitae. Aliquam gravida lectus sed placerat posuere. Nam sed tempus sem. Aenean tortor ipsum, elementum et lacus vel, aliquet venenatis purus.
                 
                 """, myTitle: "Loreeem", mySubTitle: "wea")
            Page(text: "Ya terminó.", myTitle: "The end.", mySubTitle: nil)
            Page(text: "ola culeros les habla el anticristo 3000", myTitle: "Lanzate por unas caguamas así bien frias pero en fa carnal", mySubTitle: nil)

        }
    }
}

#Preview {
    MyBook()
}
