//
//  BubbleMessage.swift
//  YetAnother
//
//  Created by Diana Jupiter Monroy Salazar on 2/20/26.
//

import SwiftUI

// Minimal message model to satisfy usage in this view.
struct Message: Identifiable, Hashable {
    let id: UUID
    let text: String
    let user: String

    init(id: UUID = UUID(), text: String, user: String) {
        self.id = id
        self.text = text
        self.user = user
    }
}

struct BubbleMessage: View {
    let message: Message
    let current: Bool

    var body: some View {
        HStack {
            if(current){Spacer()}
            Text(message.text)
                .padding(12)
                //.background(current ? Color.blue : Color.green.opacity(0.9))
                .glassEffect(.clear.tint(current ? Color.blue.opacity(0.6) : Color.green.opacity(0.9)), in: .rect(cornerRadius: 16))
                .foregroundStyle(.primary)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                
                
            if(!current){Spacer()}
        }
            
        //.animation(.default, value: message)
    }
}

#Preview {
    VStack(spacing: 12) {
        BubbleMessage(message: Message(text: "Hello from me", user: "Diana"), current: true)
        BubbleMessage(message: Message(text: "And a reply from them:D", user: "JUPiTER"), current: false)
    }
    .padding()
}
