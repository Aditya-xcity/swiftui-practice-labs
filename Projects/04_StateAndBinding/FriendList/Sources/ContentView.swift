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
    @State var friends: [Friend] = [Friend("Friend 1"), Friend("Friend 2"), Friend("Friend 3"), Friend("Friend 4")]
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
