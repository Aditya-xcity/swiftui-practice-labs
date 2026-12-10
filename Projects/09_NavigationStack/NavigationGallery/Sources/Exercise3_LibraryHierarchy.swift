import SwiftUI

struct Book: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let author: String
    let pages: Int
}

struct Category: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let books: [Book]
}

struct CategoryListView: View {
    let categories = [
        Category(
            name: "Technology",
            books: [
                Book(title: "Swift Basics", author: "R. Mehta", pages: 240),
                Book(title: "Intro to AI", author: "S. Kapoor", pages: 310),
                Book(title: "Web Design", author: "A. Kumar", pages: 180),
            ]),
        Category(
            name: "Science",
            books: [
                Book(title: "Our Universe", author: "A. Rao", pages: 280)
            ]),
        Category(
            name: "History",
            books: [
                Book(title: "World History", author: "M. Sharma", pages: 350)
            ]),
    ]

    var body: some View {
        NavigationStack {
            List(categories) { category in
                NavigationLink(value: category) {
                    HStack {
                        Text(category.name)
                        Spacer()
                        Text("(\(category.books.count))")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Library")
            .navigationDestination(for: Category.self) { category in
                BookListView(category: category)
            }
            .navigationDestination(for: Book.self) { book in
                BookDetailView(book: book)
            }
        }
    }
}

struct BookListView: View {
    let category: Category

    var body: some View {
        List(category.books) { book in
            NavigationLink(value: book) {
                Text(book.title)
            }
        }
        .navigationTitle(category.name)
    }
}

struct BookDetailView: View {
    let book: Book

    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: "book.closed.fill")
                .font(.system(size: 70))
                .foregroundStyle(.blue)

            Text(book.title)
                .font(.largeTitle)
                .bold()

            Text("Author: \(book.author)")
            Text("Pages: \(book.pages)")
            Text("Rating: 4.5 / 5")
        }
        .font(.title3)
        .padding()
        .navigationTitle(book.title)
    }
}

#Preview {
    CategoryListView()
}
