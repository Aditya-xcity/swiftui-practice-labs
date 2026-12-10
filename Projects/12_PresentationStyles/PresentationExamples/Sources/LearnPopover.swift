import SwiftUI

struct LearnPopover: View {
    @State private var showPopover = false
    var body: some View {
        Button {
            showPopover.toggle()
        } label: {
            Image(systemName: "info.circle")
                .font(.largeTitle)
        }
        .accessibilityLabel("Show information")
        .popover(isPresented: $showPopover) {
            Text("Popovers show helpful context without leaving the current screen.").padding()
        }
    }
}

#Preview {
    LearnPopover()
}
