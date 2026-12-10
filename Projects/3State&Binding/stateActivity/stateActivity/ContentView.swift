//
//  ContentView.swift
//  stateActivity
//

import SwiftUI

struct ContentView: View {
    @State var bgColor: Color = .teal
    var body: some View {
        VStack() {
            Spacer()
            ChildView(bgColor: $bgColor)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(bgColor)
    }
}

struct ChildView: View {
    @Binding var bgColor: Color
    var colors: [Color] = [.red,.green,.blue,.teal,.orange,.pink,.gray,.black,.purple,.brown,.cyan,.white,.indigo]
    var body: some View {
        HStack() {
            Button {
                bgColor = .red
            } label: {
                Circle()
                    .fill(.red)
                    .frame(width: 50, height: 50)
                    .overlay{
                        Circle()
                            .strokeBorder(.black, lineWidth: 2)
                    }
            }
            
            Button {
                bgColor = .green
            } label: {
                Circle()
                    .frame(width: 50, height: 50)
                    .foregroundStyle(.green)
                    .overlay{
                        Circle()
                            .strokeBorder(.black, lineWidth: 2)
                    }
            }
            
            Button {
                bgColor = .blue
            } label: {
                Circle()
                    .frame(width: 50, height: 50)
                    .foregroundStyle(.blue)
                    .overlay{
                        Circle()
                            .strokeBorder(.black, lineWidth: 2)
                    }
            }
            Button("Random"){
                bgColor = colors.randomElement()!
            }
            .frame(width: 80, height: 50)
            .background(.gray)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay{
                RoundedRectangle(cornerRadius: 20)
                    .strokeBorder(.black, lineWidth: 2)
            }
            
        }
    }
}

#Preview {
    ContentView()
}
