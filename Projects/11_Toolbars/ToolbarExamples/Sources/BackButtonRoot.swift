import SwiftUI

struct BackButtonRoot: View {
    var body: some View {
        NavigationStack {
            NavigationLink("Open Details") {
                DetailScreen()
            }
            .navigationTitle("Home")
        }
    }
}

struct DetailScreen: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack {
            Text("Hello")
        }
        .navigationTitle("Detail")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    dismiss()
                } label: {
                    HStack {
                        Image(systemName: "house.fill")
                        Text("Home")
                    }
                }
            }
        }
    }
}

#Preview {
    BackButtonRoot()
}
