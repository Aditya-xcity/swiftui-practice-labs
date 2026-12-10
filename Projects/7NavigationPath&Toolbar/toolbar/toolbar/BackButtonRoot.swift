//
//  BackButtonRoot.swift
//  toolbar
//

import SwiftUI

struct BackButtonRoot: View {
    var body: some View {
        NavigationStack{
            NavigationLink("Open Details") {
                EditScreen()
            }
            .navigationTitle("Home")
        }
    }
}

struct DetailScreen: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        VStack{
            Text("Hello")
        }
        .navigationTitle("Detail")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading){
                Button {
                    dismiss()
                } label: {
                    HStack{
                        Image(systemName: "chevron.left")
                        Text("Back")
                    }
                }
            }
        }
    }
}

#Preview {
    BackButtonRoot()
}
