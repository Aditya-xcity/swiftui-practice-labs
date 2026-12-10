//
//  ContentView.swift
//  chart
//

import SwiftUI
import Charts

struct Pancake: Identifiable {
    var id = UUID()
    var name: String
    var sales: Int
}

struct Series: Identifiable {
    var id = UUID()
    var shopName: String
    var data: [Pancake]
    
    init(_ shopName: String, _ data: [Pancake]){
        self.shopName = shopName
        self.data = data
    }
}

var data1: [Pancake] = [
    .init(name: "P1", sales: 916),
    .init(name: "P2", sales: 521),
    .init(name: "P3", sales: 200),
    .init(name: "P4", sales: 300),
    .init(name: "P5", sales: 321),
    .init(name: "P6", sales: 250)
]

var data2: [Pancake] = [
    .init(name: "P1", sales: 200),
    .init(name: "P2", sales: 200),
    .init(name: "P3", sales: 200),
    .init(name: "P4", sales: 200),
    .init(name: "P5", sales: 200),
    .init(name: "P6", sales: 200)
]
var data3: [Pancake] = [
    .init(name: "P1", sales: 900),
    .init(name: "P6", sales: 900)
]
var data4: [Pancake] = [
    .init(name: "P1", sales: 800),
    .init(name: "P6", sales: 900)
]
var data5: [Pancake] = [
    .init(name: "P1", sales: 700),
    .init(name: "P6", sales: 900)
]
var data6: [Pancake] = [
    .init(name: "P1", sales: 600),
    .init(name: "P6", sales: 900)
]
var data7: [Pancake] = [
    .init(name: "P1", sales: 500),
    .init(name: "P6", sales: 900)
]
var data8: [Pancake] = [
    .init(name: "P1", sales: 400),
    .init(name: "P6", sales: 900)
]
var series: [Series] = [Series("a", data2), Series("b", data3), Series("b", data4), Series("b", data5) , Series("b", data6), Series("b", data7), Series("b", data8)]

struct ContentView: View {
    
    var body: some View {
        Chart (series) { s in
            ForEach(s.data) { item in
                LineMark (
                    x: .value("Sales", item.name),
                    y: .value("Name", item.sales)
                )
                .foregroundStyle(by: .value("shopName", s.shopName))
                .symbol(by: .value("shopName", s.shopName))
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
