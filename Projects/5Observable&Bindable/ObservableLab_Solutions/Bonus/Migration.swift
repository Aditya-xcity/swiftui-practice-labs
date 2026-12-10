//
//  Migration.swift
//  ObservableLab_Solutions
//

import Observation
import SwiftUI

@Observable
class ShoppingCart
{
    var items: [String] = []
    var coupon = ""
    @ObservationIgnored var internalLog: [String] = []
}

struct CartView: View
{
    @State private var cart = ShoppingCart()

    var body: some View
    {
        @Bindable var cart = cart

        VStack
        {
            TextField("Coupon", text: $cart.coupon)
            Text("\(cart.items.count) items")
        }
    }
}


#Preview
{
    CartView()
}
