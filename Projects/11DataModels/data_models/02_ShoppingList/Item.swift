//
//  Item.swift
//  data_models
//

import Foundation

struct Item: Identifiable, Codable {
    var id = UUID()
    var name: String
    var quantity = 1
    var isBought = false
}
