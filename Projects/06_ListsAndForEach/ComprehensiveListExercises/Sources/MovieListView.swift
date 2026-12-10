import SwiftUI

struct Movie: Identifiable {
    let id = UUID()
    let title: String
    let year: String
    let rating: Double
}

struct MovieListView: View {

    let movies = [
        Movie(title: "Inception", year: "2010", rating: 8.8),
        Movie(title: "Interstellar", year: "2014", rating: 8.7),
        Movie(title: "3 Idiots", year: "2009", rating: 8.4),
        Movie(title: "Dangal", year: "2016", rating: 8.3),
        Movie(title: "Coco", year: "2017", rating: 8.4),
        Movie(title: "Dune", year: "2021", rating: 8.0),
    ]

    var body: some View {
        List {
            Section {
                ForEach(movies) { movie in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(movie.title)
                                .bold()

                            Text("\(movie.year)")
                                .foregroundStyle(.secondary)
                                .font(.caption)
                        }

                        Spacer()

                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)

                        Text(String(format: "%.1f", movie.rating))
                    }
                }
            } header: {
                Text("Movies")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.primary)
            }
        }
    }
}

#Preview {
    MovieListView()
}
