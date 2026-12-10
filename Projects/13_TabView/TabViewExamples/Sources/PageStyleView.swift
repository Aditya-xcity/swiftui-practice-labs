import SwiftUI

struct PageStyleView: View {
    var body: some View {
        TabView {
            Group {
                Text("Welcome to Page 1")
                    .font(.title.bold())
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.red.opacity(0.5))
            }
            Group {
                Text("This is page 2")
                    .font(.title.bold())
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.green.opacity(0.5))
            }

            Group {
                Text("Explore page 3")
                    .font(.title.bold())
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.blue.opacity(0.5))
            }

        }
        .tabViewStyle(.page)
        .ignoresSafeArea(edges: .all)
    }
}

#Preview {
    PageStyleView()
}
