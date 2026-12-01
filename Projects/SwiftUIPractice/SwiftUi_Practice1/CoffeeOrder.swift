import SwiftUI

enum CoffeeSize: String, CaseIterable, Identifiable {
  case small = "S"
  case medium = "M"
  case large = "L"

  var id: Self { self }

  var price: Double {
    switch self {
    case .small:
      return 3.00
    case .medium:
      return 4.00
    case .large:
      return 5.00
    }
  }
}

struct CoffeeOrderView: View {

  @State private var selectedSize: CoffeeSize = .medium
  @State private var quantity = 2
  @State private var extraShot = true

  private let extraShotPrice = 0.75

  private var total: Double {
    let pricePerCup =
      selectedSize.price
      + (extraShot ? extraShotPrice : 0)

    return pricePerCup * Double(quantity)
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 26) {
      Text("Coffee order")
        .font(.system(size: 27, weight: .bold))
        .foregroundStyle(.primary)
      Picker("Coffee size", selection: $selectedSize) {
        ForEach(CoffeeSize.allCases) { size in
          Text(size.rawValue)
            .tag(size)
        }
      }
      .pickerStyle(.segmented)
      Stepper(
        "Quantity: \(quantity)",
        value: $quantity,
        in: 1...99
      )
      .font(.system(size: 18))

      Toggle(isOn: $extraShot) {
        Text("Extra shot (+$0.75)")
          .font(.system(size: 18))
      }
      .tint(.green)

      VStack(spacing: 16) {
        Divider()

        HStack {
          Text("Total")
            .font(.system(size: 20, weight: .bold))

          Spacer()

          Text(
            total,
            format: .currency(code: "USD")
          )
          .font(.system(size: 22, weight: .bold))
        }
      }
      .padding(.top, 6)

      Text("Total = size price × quantity + extra shot")
        .font(.system(size: 15))
        .foregroundStyle(.secondary)
        .frame(maxWidth: .infinity)
        .multilineTextAlignment(.center)
        .padding(.top, 12)

      Spacer(minLength: 0)
    }
    .padding(22)
    .frame(
      maxWidth: .infinity,
      maxHeight: .infinity,
      alignment: .topLeading
    )
    .background(Color(.systemBackground))
    .clipShape(RoundedRectangle(cornerRadius: 22))
    .overlay {
      RoundedRectangle(cornerRadius: 22)
        .stroke(
          Color.gray.opacity(0.3),
          lineWidth: 1.5
        )
    }
    .padding(18)
    .background(Color(.systemGray6))
  }
}

#Preview {
  CoffeeOrderView()
}
