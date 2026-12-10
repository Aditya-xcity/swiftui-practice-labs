//
//  q1.swift
//  control
//

import SwiftUI

struct GreetingView: View {
    @State var firstName: String = ""
    @State var lastName: String = ""
    var body: some View {
        VStack(alignment: .leading){
            VStack(alignment: .leading){
                Text("Greeting App")
                    .font(.title2)
                    .bold()
                TextField("Ada", text: $firstName)
                    .frame(height: 40)
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                    .padding(.horizontal)
                    .overlay {
                        RoundedRectangle(cornerRadius: 5)
                            .strokeBorder(.gray, lineWidth: 1)
                    }
                TextField("Lovelace", text: $lastName)
                    .frame(height: 40)
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                    .padding(.horizontal)
                    .overlay {
                        RoundedRectangle(cornerRadius: 5)
                            .strokeBorder(.gray, lineWidth: 1)
                    }
                Spacer()
                    .frame(height: 30)
                HStack{
                    Spacer()
                    VStack(spacing: 20){
                        var greeting: String = firstName == "" ? "" : "Welcome, \(firstName) \(lastName)"
                            
                        Text(greeting)
                            .font(.title2)
                            .bold()
                        Text("Shown only when both fields are filled")
                            .font(.caption)
                            .foregroundStyle(.gray)
                        Text("Empty field: the greeting stays hidden")
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }
                    Spacer()
                }
            }
            .padding()
            .frame(width: 350, height: 300)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(radius: 2)
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.gray.opacity(0.1))
        
    }
}

#Preview {
    GreetingView()
}
