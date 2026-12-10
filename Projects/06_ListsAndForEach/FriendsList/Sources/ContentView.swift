import SwiftUI

struct Friend: Identifiable {
    var id = UUID()
    var name: String
}

struct ContentView: View {

    @State private var friends: [Friend] = [
        Friend(name: "Friend 1"), Friend(name: "Friend 2"), Friend(name: "Friend 3"),
        Friend(name: "Friend 4"), Friend(name: "Friend 5"),
    ]

    @State private var newFriend: String = ""

    var body: some View {
        Text("Friend List")
            .font(.title)
            .bold()

        List(friends) {
            friend in
            Text(friend.name)
        }
        TextField("Add a new friend ", text: $newFriend)
            .padding()
            .onSubmit {
                let name = newFriend.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !name.isEmpty else { return }
                friends.append(Friend(name: name))
                newFriend = ""
            }
    }
}

#Preview {
    ContentView()
}
