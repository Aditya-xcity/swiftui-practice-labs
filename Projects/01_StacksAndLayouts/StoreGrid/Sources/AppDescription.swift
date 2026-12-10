import SwiftUI

struct AppDescription: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
    let genre: String
    let imageName: String
    let rating: Double
}
