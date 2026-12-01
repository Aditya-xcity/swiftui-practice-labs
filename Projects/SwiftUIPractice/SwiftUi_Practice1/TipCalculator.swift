import SwiftUI

struct TipCalculatorView: View {

  @State private var bill = "84.50"
  @State private var tipPercentage = 20
  @State private var people = 4

  private var billAmount: Double {
    Double(bill) ?? 0
  }

  private var tipAmount: Double {
    billAmount * Double(tipPercentage) / 100
  }

  private var perPersonTotal: Double {
    (billAmount + tipAmount) / Double(people)
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 24) {
      Text("Tip calculator")
        .font(.system(size: 27, weight: .bold))

      VStack(alignment: .leading, spacing: 6) {
        Text("Bill")
          .font(.system(size: 16))
          .foregroundStyle(.secondary)

        TextField("Enter bill amount", text: $bill)
          .keyboardType(.decimalPad)
          .font(.system(size: 20))
          .padding(12)
          .background(Color(.systemBackground))
          .clipShape(RoundedRectangle(cornerRadius: 10))
          .overlay {
            RoundedRectangle(cornerRadius: 10)
              .stroke(
                Color.gray.opacity(0.4),
                lineWidth: 1.5
              )
          }
      }
      VStack(alignment: .leading, spacing: 6) {
        Text("Tip")
          .font(.system(size: 16))
          .foregroundStyle(.secondary)

        Picker("Tip percentage", selection: $tipPercentage) {
          Text("10%").tag(10)
          Text("15%").tag(15)
          Text("20%").tag(20)
        }
        .pickerStyle(.segmented)
      }
      Stepper(
        "People: \(people)",
        value: $people,
        in: 1...20
      )
      .font(.system(size: 18))

      VStack(spacing: 16) {
        Divider()

        HStack {
          Text("Tip")
            .font(.system(size: 18))

          Spacer()

          Text(tipAmount, format: .currency(code: "USD"))
            .font(.system(size: 18))
        }

        HStack {
          Text("Per person")
            .font(.system(size: 19, weight: .bold))

          Spacer()

          Text(
            perPersonTotal,
            format: .currency(code: "USD")
          )
          .font(.system(size: 19, weight: .bold))
        }
      }
      .padding(.top, 8)

      Spacer(minLength: 0)
    }
    .padding(22)
    .frame(
      maxWidth: .infinity, maxHeight: .infinity,
      alignment: .topLeading
    )
    .background(Color(.systemBackground))
    .clipShape(RoundedRectangle(cornerRadius: 22))
    .overlay {
      RoundedRectangle(cornerRadius: 22)
        .stroke(Color.gray.opacity(0.3), lineWidth: 1.5)
    }
    .padding(18)
    .background(Color(.systemGray6))
  }
}

#Preview {
  TipCalculatorView()
}
