//
//  MessageApp.swift
//  YetAnother
//
//  Created by Diana Jupiter Monroy Salazar on 2/20/26.
//

import SwiftUI

struct MessageApp: View {
    // Track the author toggle for the next message only
    @State private var mensaje: String = ""
    @State private var current: Bool = false
    // Store sent messages so they don't change after being added
    @State private var messages: [Message] = [
        //Message(text: "Mensaje 1", user: "Diana")
    ]
    @FocusState private var isMessageFieldFocused: Bool

    var body: some View {
        VStack {
            ScrollViewReader { proxy in
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 10) {
                        ForEach(messages) { msg in
                            BubbleMessage(message: msg, current: msg.user == "Diana")
                        }
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                    }
                    //.border(.pink)
                }

                .onChange(of: messages.count) { oldValue, newValue in
                    if let lastID = messages.last?.id {
                        withAnimation {
                            proxy.scrollTo(lastID, anchor: .bottom)
                        }
                    }
                }
                //.border(.black)
            }
            

            
        }
        .contentShape(Rectangle())
        .onTapGesture {
            isMessageFieldFocused = false
        }
        .padding()
        .background(Image("MessageBG").resizable().frame(width: 1200, height: 1500))
        
        HStack {
            Spacer()
            Spacer()
            TextField("", text: $mensaje, prompt: Text(" "), axis: .vertical)
                .focused($isMessageFieldFocused)
                .padding(.vertical, 5)
                .accessibilityLabel("Escribe tu mensaje")
                .glassEffect(.clear.tint(.green), in: .rect(cornerRadius: 16))
                .background(.thinMaterial.opacity(0.1))
                
            Button("Enviar")  {
                if mensaje != "" {
                    withAnimation(){
                        // Create a new immutable message and append it
                        //let nextIndex = messages.count + 1
                        current.toggle()
                        let newMessage = Message(
                            text: mensaje,
                            user: (current == true ? "Diana" : "Jupiter")
                        )
                        messages.append(newMessage)
                        mensaje = ""
                        isMessageFieldFocused = false
                        
                        
                    }
                }
            }
            .buttonStyle(.glass)
            .padding()
        }
        
    }
}

#Preview {
    MessageApp()
}

