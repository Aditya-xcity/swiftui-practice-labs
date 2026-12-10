import SwiftUI

struct CounterView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 20) {

            Text("Counter")
                .font(.title)
                .bold()

            Text("\(count)")
                .font(.system(size: 60))
                .foregroundColor(count == 20 ? .red : .black)

            Stepper("Count (0 to 20)", value: $count, in: 0...20)

            Text("Stepper range: 0...20")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
    }
}

#Preview {
    CounterView()
}
