//
//  q2.swift
//  UIExerice
//

import SwiftUI

struct Movie: Identifiable {
    let id = UUID()
    let title: String
    let year: Int
    let rating: Double
    init(_ title: String, _ year: Int, _ rating: Double){
        self.title = title
        self.year = year
        self.rating = rating
    }
}



struct MovieList: View {
    var movies = [Movie("Avengers Endgame (Encore)", 2026, 8.4), Movie("Spider-Man: Brand New Day",2026,7.9), Movie("Dhurandhar", 2025, 8.2), Movie("Drishyam", 2026, 7.8)]
    var body: some View {
        NavigationView{
            List(movies) { movie in
                HStack{
                    VStack(alignment: .leading){
                        Text(movie.title)
                            
                        Text(String(format: "%d", locale: nil, movie.year))
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                    Text(String(format: "%.1f", movie.rating))
                }
            }
            .listStyle(.plain)
            .navigationTitle("Movies")
        }
        .background(.white)
    }
}

#Preview {
    MovieList()
}
