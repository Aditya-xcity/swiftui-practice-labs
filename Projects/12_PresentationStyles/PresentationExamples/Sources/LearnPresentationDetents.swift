import SwiftUI

struct LearnPresentationDetents: View {

    @State private var showDetent = false

    var body: some View {

        Button("Show Detents") {
            showDetent.toggle()
        }
        .sheet(isPresented: $showDetent) {
            Text("Different Detents Types")
                .presentationDetents([.fraction(0.2), .medium, .large])
        }
    }
}

#Preview {
    LearnPresentationDetents()
}
