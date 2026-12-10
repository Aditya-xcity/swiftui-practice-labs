import SwiftUI

struct LazyFlagListView: View {
    var body: some View {
        ScrollView{
            LazyVStack {
                ForEach(flags, id: \.self) { flag in
                    Image(flag.code)
                        .resizable()
                        .frame(width: 300, height: 200)
                        .cornerRadius(20)
                    Text(flag.name)
                        .onAppear {
                            print("\(flag.name)")
                        }
                }
            }
            .padding()
        }
    }
}

#Preview {
    LazyFlagListView()
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Lazy vertical list") { LazyFlagListView() }
                NavigationLink("Lazy grid") { LazyFlagGridView() }
            }
            .navigationTitle("Flag Layouts")
        }
    }
}
