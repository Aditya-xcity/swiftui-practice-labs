import SwiftUI

struct TipCalculatorView: View {
    @State private var bill = "84.50"
    @State private var tip = 20
    @State private var people = 4

    var tipAmount: Double {
        (Double(bill) ?? 0) * Double(tip) / 100
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Tip calculator")
                .font(.title2).bold()

            TextField("Bill", text: $bill)
                .keyboardType(.decimalPad)
                .textFieldStyle(.roundedBorder)

            Picker("Tip", selection: $tip) {
                Text("10%").tag(10)
                Text("15%").tag(15)
                Text("20%").tag(20)
            }
            .pickerStyle(.segmented)

            Stepper("People: \(people)", value: $people, in: 1...20)

            Divider()

            Text("Tip: \(tipAmount, format: .currency(code: "USD"))")

            Text(
                "Per person: \(((Double(bill) ?? 0) + tipAmount) / Double(people), format: .currency(code: "USD"))"
            )
            .bold()
        }
        .padding()
    }
}
#Preview {
    TipCalculatorView()
}
