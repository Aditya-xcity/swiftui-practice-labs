import SwiftUI

struct LearnSheets: View {
    @State private var showSheet = false
    var body: some View {
        Button("Open Sheet") {
            showSheet.toggle()
        }
        .sheet(isPresented: $showSheet) {
            SheetDetailView()
        }
    }
}

#Preview {
    LearnSheets()
}
