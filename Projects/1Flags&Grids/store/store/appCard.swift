//
//  appCard.swift
//  store
//

import SwiftUI
import Foundation

struct AppCard: View {
    var app: AppDesc
    var body: some View {
        HStack() {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.gray.opacity(0.1))
                .frame(width: 100, height: 100)
            VStack(alignment: .leading) {
                Text(app.name)
                    .font(.headline)
                Text(app.genre)
                    .font(.caption)
            }
            let buttonText: String = app.price == 0 ? "Get" : "₹ \(app.price)"
            Button(buttonText) {
                
            }
        }
    }
}

#Preview {
    AppCard(app: apps[0])
}
