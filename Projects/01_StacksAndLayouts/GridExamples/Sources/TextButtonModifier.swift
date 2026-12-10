import SwiftUI

struct TextButtonModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(width: 50, height: 50)
            .background(Color(red: 65/255, green: 65/255, blue: 65/255))
            .clipShape(Circle())
    }
}

struct TextButtonModifierExampleView: View {
    var body: some View {
        HStack(spacing: 16) {
            Button("One") {}
                .modifier(TextButtonModifier())
            Button("Two") {}
                .modifier(TextButtonModifier())
        }
    }
}
