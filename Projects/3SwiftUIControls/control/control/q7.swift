//
//  q7.swift
//  control
//

import SwiftUI

struct CoffeeOrderView: View {
    @State private var size = "M"
    @State private var quantity = 2
    @State private var extraShot = true

    var sizePrice: Double {
        switch size {
        case "S": return 3.50
        case "M": return 4.00
        default: return 4.50
        }
    }

    var total: Double {
        (sizePrice + (extraShot ? 0.75 : 0)) * Double(quantity)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Coffee order")
                .font(.system(size: 18, weight: .bold))

            HStack(spacing: 0) {
                ForEach(["S", "M", "L"], id: \.self) { item in
                    Button {
                        size = item
                    } label: {
                        Text(item)
                            .font(.system(size: 13, weight: size == item ? .bold : .regular))
                            .foregroundColor(.primary)
                            .frame(maxWidth: .infinity)
                            .frame(height: 30)
                            .background {
                                if size == item {
                                    RoundedRectangle(cornerRadius: 6)
                                        .fill(Color.white)
                                        .overlay {
                                            RoundedRectangle(cornerRadius: 6)
                                                .stroke(Color.gray.opacity(0.4), lineWidth: 1.5)
                                        }
                                }
                            }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(3)
            .background(Color(red: 0.92, green: 0.91, blue: 0.87))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            HStack {
                Text("Quantity: \(quantity)")
                    .font(.system(size: 14))

                Spacer()

                HStack(spacing: 0) {
                    Button {
                        if quantity > 1 { quantity -= 1 }
                    } label: {
                        Image(systemName: "minus")
                            .frame(width: 32, height: 30)
                    }

                    Rectangle()
                        .fill(Color.gray.opacity(0.4))
                        .frame(width: 1, height: 24)

                    Button {
                        if quantity < 20 { quantity += 1 }
                    } label: {
                        Image(systemName: "plus")
                            .frame(width: 32, height: 30)
                    }
                }
                .foregroundColor(.primary)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.4), lineWidth: 1.5)
                }
            }

            HStack {
                Text("Extra shot (+$0.75)")
                    .font(.system(size: 14))

                Spacer()

                Toggle("", isOn: $extraShot)
                    .labelsHidden()
                    .tint(Color(red: 0, green: 0.67, blue: 0.49))
            }

            Divider()
                .padding(.top, 4)

            HStack {
                Text("Total")
                    .font(.system(size: 15, weight: .bold))

                Spacer()

                Text(String(format: "$%.2f", total))
                    .font(.system(size: 15, weight: .bold))
            }

            Text("Total = size price x quantity + extra shot")
                .font(.system(size: 11))
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity)
                .padding(.top, 4)

        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.25), lineWidth: 1.5)
        }
        .padding(10)
        .background(Color(red: 0.96, green: 0.955, blue: 0.93))
    }
}

#Preview {
    CoffeeOrderView()
}
