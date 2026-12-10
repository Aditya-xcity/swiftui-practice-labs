//
//  PathDemo.swift
//  toolbar
//

import SwiftUI
struct PathDemo: View {
    @State var path = NavigationPath()
    var body: some View {
        NavigationStack(path: $path) {
            VStack{
                Text("Home")
                Button("Pizza"){
                    path.append("pizza")
                }
                Button("Numbers"){
                    path.append(100)
                }
            }
        }
        .navigationDestination(for: String.self) { item in
            Text("Item \(item)")
        }
        .navigationDestination(for: Int.self) { number in
            Text("Item \(number)")
        }
    }
}

#Preview {
    PathDemo()
}
