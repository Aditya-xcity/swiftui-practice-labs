//
//  MovieCardsView.swift
//  dynamicListView
//

import SwiftUI

struct MovieCard: Identifiable {
    let id = UUID()
    let title: String
    let genre: String
    let imageName: String
}

struct MovieCardsView: View {
    let movies: [MovieCard] = [
        MovieCard(title: "Silent Horizon", genre: "Thriller", imageName: "silentHorizon"),
        MovieCard(title: "The Last Signal", genre: "Mystery", imageName: "lastSignal"),
        MovieCard(title: "Summer Roads", genre: "Drama", imageName: "summerRoads")
    ]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 18) {
                ForEach(movies) { movie in
                    VStack(alignment: .leading, spacing: 10) {
                        Image(movie.imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 210, height: 270)
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                        Text(movie.title)
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(.white)
                            .lineLimit(1)
                        Text(movie.genre)
                            .font(.system(size: 16))
                            .foregroundStyle(.white.opacity(0.65))
                    }
                    .frame(width: 210, alignment: .leading)
                }
            }
            .padding(18)
        }
        .background(Color.black)
    }
}


#Preview {
    MovieCardsView()
}
