import SwiftUI
import Foundation

let rows = [GridItem(.fixed(80), spacing: 100), GridItem(.fixed(80), spacing: 100), GridItem(.fixed(80))]

struct RecommendedAppsGridView: View {
    var body: some View {
        ScrollView(.horizontal){
            LazyHGrid(rows: rows, spacing: 20){
                ForEach(apps){ app in
                    AppCard(app: app)
                }
            }
        }
    }
}

#Preview {
    RecommendedAppsGridView()
}
