import SwiftUI

struct TabView2App: View {
    var body: some View {
        TabView {
            Tab("Today", systemImage: "doc.text.image") {
                TodayView()
            }
            Tab("Games", systemImage: "gamecontroller.fill") {
                GamesView()
            }
            Tab("Apps", systemImage: "square.stack.3d.up.fill") {
                AppsView()
            }
        }
    }
}

struct TodayView: View {
    @State private var showProfileSheet = false
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Featured Story") {
                    TodayDetailView()
                }
            }
            .navigationTitle("Today")
            .toolbar {
                Button {
                    showProfileSheet = true
                } label: {
                    Image(systemName: "person.crop.circle")
                }
                .accessibilityLabel("Show profile")
            }
            .sheet(isPresented: $showProfileSheet) {
                ProfileView()
            }
        }
    }
}

struct TodayDetailView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Build with SwiftUI").font(.largeTitle.bold())
            Text(
                "Compose views, manage state, and connect screens with NavigationStack to create an adaptive app."
            )
            .font(.body)
            Spacer()
        }
        .padding()
        .navigationTitle("Featured Story")
    }
}

struct GamesView: View {
    var body: some View {
        ContentUnavailableView(
            "No Games", systemImage: "gamecontroller", description: Text("Your games library is empty.")
        )
        .font(.largeTitle)
        .navigationTitle("Games")
    }
}

struct AppsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "No Apps", systemImage: "square.stack.3d.up",
                description: Text("Your apps library is empty.")
            )
            .navigationTitle("Apps")
        }
    }
}

#Preview {
    TabView2App()
}
