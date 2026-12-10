//
//  Lab1View.swift
//  Charts_solution
//

import SwiftUI
import Charts

struct Lab1View: View {
    let sales = [
        ("Tea", 40),
        ("Coffee", 30),
        ("Sandwich", 25),
        ("Burger", 20)
    ]

    var body: some View {
        VStack {
            Text("Canteen Sales")
                .font(.title)

            Chart(sales, id: \.0) { item in
                BarMark(
                    x: .value("Sales", item.1),
                    y: .value("Item", item.0)
                )
            }
        }
        .padding()
    }
}
#Preview {
    Lab1View()
}

