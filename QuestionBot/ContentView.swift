//
//  ContentView.swift
//  QuestionBot
//

import SwiftUI

struct ContentView: View {
    @State private var response: String = "Hello Human, I'm QuestionBot.\nAsk me a question"
    @State private var question: String = ""
    private var curves: CGFloat = 8
    
    var body: some View {
        ZStack {
            //Background Color
            Color.gray.opacity(0.5).edgesIgnoringSafeArea(.all)
            
            VStack {
                VStack {
                    //QuestionBot Response
                    HStack {
                        Text("🤖")
                            .font(.system(size: 60))
                        Text(response)
                        
                        Spacer()
                    }
                    .padding(5)
                    .frame(maxWidth: .infinity)
                    
                    //Question Text Field
                    TextField("Type your question", text: $question)
                        .padding()
                        .padding(.vertical, 10)
                        .frame(maxWidth: .infinity)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: curves))
                    
                    //Button for asking a question
                    Button {
                        response = Responder.responseTo(question)
                    } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: curves)
                                .foregroundStyle(.blue)
                                .frame(height: 60)
                            
                            Text("Ask")
                                .foregroundStyle(Color.white)
                        }
                    }
                }
                .padding(10)
                .background(.gray.opacity(0.3))
                .clipShape(RoundedRectangle(cornerRadius: curves))
                
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
