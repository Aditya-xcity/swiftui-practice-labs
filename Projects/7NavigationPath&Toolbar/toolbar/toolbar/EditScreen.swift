//
//  EditScreen.swift
//  toolbar
//

import SwiftUI

struct EditScreen: View {
    @Environment(\.dismiss) var dismiss
    @State var text = ""
    @State var asDiscard = false
    var body: some View {
        TextEditor(text: $text)
            .padding()
            .navigationTitle("Editor")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button{
                        if text.isEmpty{
                            dismiss()
                        } else {
                            asDiscard = true
                        }
                            
                    } label: {
                        Label("Back", systemImage: "chevron.left")
                            .labelStyle(.titleAndIcon)
                    }
                }
            }
            .confirmationDialog("Discard your change", isPresented: $asDiscard, titleVisibility: .visible){
                HStack{
                    Button("Discard", role: .destructive) {dismiss()}
                    Button("Keep Editing", role: .cancel) {}
                }
            }
    }
}

#Preview {
    EditScreen()
}
