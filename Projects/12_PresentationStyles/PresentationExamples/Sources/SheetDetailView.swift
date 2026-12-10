import SwiftUI

struct SheetDetailView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "doc.text").font(.largeTitle).foregroundStyle(.tint)
                Text("Sheet Details").font(.title)
                Text("A sheet presents a focused task while keeping the previous screen available.")
                    .multilineTextAlignment(.center)
            }.padding()
                .navigationTitle("Details")
                .toolbar { Button("Done") { dismiss() } }
        }
    }
}
