//
//  q6.swift
//  control
//

import SwiftUI

struct TipCalculatorView: View {
    @State private var bill = "84.50"
    @State private var tipPercentage = 20
    @State private var people = 4

    var tipAmount: Double {
        (Double(bill) ?? 0) * Double(tipPercentage) / 100
    }

    var perPerson: Double {
        ((Double(bill) ?? 0) + tipAmount) / Double(max(people, 1))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Tip calculator")
                .font(.system(size: 18, weight: .bold))

            VStack(alignment: .leading, spacing: 5) {
                Text("Bill")
                    .font(.system(size: 13))

                TextField("Bill amount", text: $bill)
                    .keyboardType(.decimalPad)
                    .padding(9)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.4), lineWidth: 1.5)
                    }
            }

            VStack(alignment: .leading, spacing: 5) {
                Text("Tip")
                    .font(.system(size: 13))

                HStack(spacing: 0) {
                    ForEach([10, 15, 20], id: \.self) { value in
                        Button {
                            tipPercentage = value
                        } label: {
                            Text("\(value)%")
                                .font(.system(size: 12, weight: tipPercentage == value ? .bold : .regular))
                                .foregroundColor(tipPercentage == value ? .primary : .gray)
                                .frame(maxWidth: .infinity)
                                .frame(height: 30)
                                .background {
                                    if tipPercentage == value {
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
            }

            HStack {
                Text("People: \(people)")
                    .font(.system(size: 14))

                Spacer()

                HStack(spacing: 0) {
                    Button {
                        if people > 1 { people -= 1 }
                    } label: {
                        Image(systemName: "minus")
                            .frame(width: 32, height: 30)
                    }

                    Rectangle()
                        .fill(Color.gray.opacity(0.4))
                        .frame(width: 1, height: 24)

                    Button {
                        if people < 30 { people += 1 }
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

            Divider()
                .padding(.top, 8)

            HStack {
                Text("Tip")
                Spacer()
                Text(String(format: "$%.2f", tipAmount))
            }
            .font(.system(size: 14))

            HStack {
                Text("Per person")
                    .fontWeight(.bold)

                Spacer()

                Text(String(format: "$%.2f", perPerson))
                    .fontWeight(.bold)
            }
            .font(.system(size: 14))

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
    TipCalculatorView()
}
