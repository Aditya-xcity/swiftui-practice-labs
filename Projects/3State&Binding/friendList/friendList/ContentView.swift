//
//  ContentView.swift
//  friendList
//

import SwiftUI

struct Friend: Identifiable {
    var id = UUID()
    var name: String
    init (_ name: String){
        self.name = name
    }
}

struct ContentView: View {
    @State private var friendName: String = ""
    @State var friends: [Friend] = [Friend("Priyanshu Sharma"), Friend("Naitik Dhiman"), Friend("Rayyan Ul Haq"), Friend("Sandeep Singh")]
    var body: some View {
        Text("Friend List")
            .font(.title)
            .bold()
        List(friends) {
            friend in
            Text(friend.name)
        }
        TextField("Enter friend name", text: $friendName)
            .padding()
            .onSubmit() {
                friends.append(Friend(friendName))
            }
    }
}

#Preview {
    ContentView()
}
