import SwiftUI

struct PageStyleView: View {
    var body: some View {
        TabView {
            Tab("Page 1", systemImage: "doc.text") {
                Text("Welcome to page 1")
                    .font(.title.bold())
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.green.opacity(0.5))
            }

            Tab("Page 2", systemImage: "doc.text") {
                Text("Welcome to page 2")
                    .font(.title.bold())
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.red.opacity(0.5))
            }
            Tab("Page 3", systemImage: "doc.text") {
                Text("Welcome to page 3")
                    .font(.title.bold())
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.blue.opacity(0.5))
            }
        }
        .tabViewStyle(.page)
        .ignoresSafeArea()
    }
}

#Preview {
    PageStyleView()
}
