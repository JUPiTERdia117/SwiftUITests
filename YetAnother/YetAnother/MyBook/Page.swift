//
//  Page.swift
//  YetAnother
//
//  Created by Diana Jupiter Monroy Salazar on 2/19/26.
//

import SwiftUI

struct Page: View {
    let text : String?
    let myTitle: String
    let mySubTitle: String?
    var body: some View {
        ZStack {
            Image("PaginaT")
                .resizable()
                .background(.yellow)
            VStack{
                Title(title: myTitle, subTitle: mySubTitle)
                
                //Spacer()
                HStack {
                    //Spacer()
                    Text(text ?? "")
                        .frame(maxWidth: 340, maxHeight:490, alignment: .topLeading)
                        
                        .multilineTextAlignment(.leading)
                        //.border(.pink)
                        .lineSpacing(7)
                        .lineHeight(.tight)
                        //.foregroundStyle(.d)
                    //Spacer()
                }
                
                Spacer()
            }
            .frame(minHeight: 700)
            //.background(.yellow)
        }
        //.border(.darkBrown, width: 2)
    }
}

#Preview {
    Page(text: """
         velit, eu pellentesque lorem. In libero nisl, pharetra tincidunt ligula vitae, egestas laoreet enim. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Morbi pharetra luctus luctus. Fusce turpis nisl, feugiat sed augue at, vehicula fermentum lectus. Nullam vitae metus eget felis rutrum aliquet placerat vitae massa. Donec fringilla est velit, id elementum neque molestie vel. Nam mattis faucibus facilisis. Nulla purus neque, fringilla finibus suscipit vitae, facilisis vel enim. Sed ut orci iaculis, viverra metus auctor, dignissim ipsum. Cras in eleifend est. Integer imperdiet malesuada nunc non imperdiet.

        Proin ullamcorper, felis at feugiat imperdiet, libero nulla interdum lacus, id gravida quam lacus non sapien. Aenean lobortis augue felis, vitae facilisis mi vestibulum non. Nam sit amet semper arcu, dapibus cursus purus. Lorem ipsum dolor sit amet
        """, myTitle: "Mitutlo", mySubTitle: nil)
}
