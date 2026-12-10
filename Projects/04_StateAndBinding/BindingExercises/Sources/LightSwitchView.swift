import SwiftUI

struct LightSwitchView: View {
    @State private var pressed: Bool = false
    var body: some View {
        VStack(spacing: 20) {
            Text("Light Switch")
                .font(.title)
                .bold()
                .offset(x: -100)
            LightIndicatorView(pressed: $pressed)
        }
    }
}

struct LightIndicatorView: View {
    @Binding var pressed: Bool
    var body: some View {
        VStack {
            HStack {
                Circle()
                    .fill(pressed ? .yellow : .gray)
                    .frame(width: 150)
                Spacer()
                Circle()
                    .fill(pressed ? .gray : .yellow)
                    .frame(width: 150)
            }
            Text(pressed ? "On" : "Off")
                .font(.title)
                .bold()
            Toggle("Light", isOn: $pressed)
                .padding(.top, 20)
        }
    }
}

#Preview {
    LightSwitchView()
}
