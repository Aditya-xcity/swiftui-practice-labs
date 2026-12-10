//
//  PathControlDemo.swift
//  toolbar
//

import SwiftUI

struct PathControlDemo: View {
    @State var path = NavigationPath()
    var body: some View {
        NavigationStack(path: $path) {
            VStack{
                Text("Home")
                Text("Screen Pushed \(path.count)")
                Button("Push a Screen"){
                    path.append("Screen\(path.count+1)")
                }
            }
            .navigationDestination(for: String.self) { name in
                DeepScreen(name: name, path: $path)
            }
        }
    }
}

struct DeepScreen: View {
    let name: String
    @Binding var path: NavigationPath
    var body: some View {
        VStack {
            Text(name)
            Text("Screen Pushed: \(path.count)")
            Button("Push screen"){
                path.append("Screen \(path.count+1)")
            }
            Button("Pop one") {
                if !path.isEmpty {
                    path.removeLast()
                }
            }
            Button("Pop to root") {
                path = NavigationPath()
            }
        }
    }
}

#Preview {
    PathControlDemo()
}
