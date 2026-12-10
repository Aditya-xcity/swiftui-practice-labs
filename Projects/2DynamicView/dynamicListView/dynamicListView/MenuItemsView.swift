//
//  MenuItemsView.swift
//  dynamicListView
//

import SwiftUI

struct MenuItem: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let price: Int
    let tag: String
    let imageName: String
}

struct MenuItemsView: View {
    @State private var quantities: [UUID: Int] = [:]

    let items: [MenuItem] = [
        MenuItem(name: "Margherita Pizza", description: "Tomato, mozzarella and basil", price: 349, tag: "VEG", imageName: "margherita"),
        MenuItem(name: "Creamy Pasta", description: "Mushrooms and parmesan", price: 299, tag: "VEG", imageName: "creamyPasta"),
        MenuItem(name: "Grilled Chicken", description: "Herbs, vegetables and jus", price: 449, tag: "HIGH PROTEIN", imageName: "grilledChicken"),
        MenuItem(name: "Chocolate Cake", description: "Dark chocolate and berries", price: 199, tag: "DESSERT", imageName: "chocolateCake")
    ]

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(items) { item in
                    HStack(spacing: 16) {
                        Image(item.imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 128, height: 128)
                            .clipShape(RoundedRectangle(cornerRadius: 18))

                        VStack(alignment: .leading, spacing: 10) {
                            Text(item.name)
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundStyle(.primary)
                            Text(item.description)
                                .font(.system(size: 15))
                                .foregroundStyle(.secondary)
                                .lineLimit(2)
                            HStack(spacing: 14) {
                                Text("₹\(item.price)")
                                    .font(.system(size: 21, weight: .bold))
                                Text(item.tag)
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundStyle(.green)
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 6)
                                    .overlay(RoundedRectangle(cornerRadius: 7).stroke(.green.opacity(0.65), lineWidth: 1))
                            }
                        }

                        Spacer(minLength: 0)

                        Button {
                            quantities[item.id, default: 0] += 1
                        } label: {
                            Image(systemName: "plus")
                                .font(.system(size: 23, weight: .medium))
                                .foregroundStyle(.orange)
                                .frame(width: 54, height: 54)
                                .background(.white, in: Circle())
                                .overlay(Circle().stroke(Color(.systemGray5), lineWidth: 1))
                                .shadow(color: .black.opacity(0.08), radius: 5, x: 0, y: 3)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(12)
                    .background(.white, in: RoundedRectangle(cornerRadius: 22))
                    .shadow(color: .black.opacity(0.07), radius: 7, x: 0, y: 3)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
}


#Preview {
    MenuItemsView()
}
