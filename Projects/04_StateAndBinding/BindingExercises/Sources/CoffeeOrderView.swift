import SwiftUI

struct CoffeeOrderView: View {
    @State private var size = "M"
    @State private var quantity = 1
    @State private var extraShot = false
    var body: some View {
        VStack(spacing: 20) {
            Text("Coffee Order")
                .font(.title)
                .bold()

            Picker("Size", selection: $size) {
                Text("S").tag("S")
                Text("M").tag("M")
                Text("L").tag("L")
            }
            .pickerStyle(.segmented)

            Stepper("Quantity: \(quantity)", value: $quantity, in: 1...20)

            Toggle("Extra shot (+$0.75)", isOn: $extraShot)

            Text("Total: $\(total, specifier: "%.2f")")
                .bold()
        }
        .padding()
    }
    var total: Double {
        let price = size == "S" ? 3.0 : size == "M" ? 4.0 : 5.0
        return (price + (extraShot ? 0.75 : 0)) * Double(quantity)
    }
}
#Preview {
    CoffeeOrderView()
}
