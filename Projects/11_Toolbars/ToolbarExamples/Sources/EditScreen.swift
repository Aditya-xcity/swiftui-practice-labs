import SwiftUI

struct EditScreen: View {

    @Environment(\.dismiss) var dismiss

    @State private var text = ""
    @State private var showingDiscardConfirmation = false

    var body: some View {

        TextEditor(text: $text)
            .padding()
            .navigationTitle("Editor")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {

                ToolbarItem(placement: .topBarLeading) {

                    Button {
                        if text.isEmpty {
                            dismiss()
                        } else {
                            showingDiscardConfirmation = true
                        }
                    } label: {
                        Label("Back", systemImage: "chevron.backward")
                            .labelStyle(.titleAndIcon)
                    }
                }
            }
            .confirmationDialog(
                "Discard your changes?",
                isPresented: $showingDiscardConfirmation,
                titleVisibility: .visible
            ) {
                Button("Discard", role: .destructive) {
                    dismiss()
                }

                Button("Keep Editing", role: .cancel) {
                }
            }
    }
}

#Preview {
    NavigationStack {
        EditScreen()
    }
}
