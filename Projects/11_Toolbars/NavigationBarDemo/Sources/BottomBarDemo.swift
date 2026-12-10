import SwiftUI

struct BottomBarDemo: View {
    @State private var count = 0
    var body: some View {
        NavigationStack {
            Text("Items:\(count)")
                .font(.largeTitle)
                .navigationTitle("Cart")
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(.red, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)

                .toolbar {
                    ToolbarItemGroup(placement: .bottomBar) {
                        Button("Remove", systemImage: "minus") {
                            if count > 0 { count -= 1 }
                        }
                        Spacer()
                        Text("\(count) Selected")
                        Spacer()
                        Button("Add", systemImage: "plus") { count += 1 }
                    }
                }
        }
    }
}

#Preview {
    BottomBarDemo()
}
