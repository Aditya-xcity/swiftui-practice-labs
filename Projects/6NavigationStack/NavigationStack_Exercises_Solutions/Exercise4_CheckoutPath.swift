// xcode: set sdk=iOS

//
//  Exercise4_CheckoutPath.swift
//  NavigationStack_Exercises_Solutions
//

import SwiftUI

enum CheckoutStep: Hashable {
    case address
    case payment
    case confirmation
}

struct CartView: View {
    @State private var path: [CheckoutStep] = []

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 20) {
                Image(systemName: "cart.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.blue)

                Text("Notebook x2 - Rs. 400")
                Text("Backpack - Rs. 1,099")
                Text("Total: Rs. 1,499")
                    .font(.title2)
                    .bold()

                Button("Proceed") {
                    path.append(.address)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Cart")
            .navigationDestination(for: CheckoutStep.self) { step in
                switch step {
                case .address:
                    AddressView(path: $path)
                case .payment:
                    PaymentView(path: $path)
                case .confirmation:
                    ConfirmationView(path: $path)
                }
            }
        }
    }
}

struct AddressView: View {
    @Binding var path: [CheckoutStep]

    var body: some View {
        VStack(spacing: 16) {
            Text("Delivery address")
                .font(.title2)
            Text("House 12, Main Road")
            Text("Gangoh, Uttar Pradesh")

            Button("Continue") {
                path.append(.payment)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle("Address")
    }
}

struct PaymentView: View {
    @Binding var path: [CheckoutStep]

    var body: some View {
        VStack(spacing: 16) {
            Text("Pay using")
                .font(.title2)
            Text("UPI")
            Text("Card")
            Text("Cash on delivery")

            Button("Pay Now") {
                path.append(.confirmation)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle("Payment")
    }
}

struct ConfirmationView: View {
    @Binding var path: [CheckoutStep]

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 70))
                .foregroundStyle(.green)

            Text("Order placed!")
                .font(.largeTitle)
                .bold()

            Text("Order no. 10234")
            Text("Items arrive in 3 days")

            Button("Back to Cart") {
                path.removeAll()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle("Done")
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    CartView()
}
