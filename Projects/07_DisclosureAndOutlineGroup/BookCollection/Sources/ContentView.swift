import SwiftUI

struct Book: Identifiable {
    let id = UUID()
    let name: String
    init(_ name: String){
        self.name = name
    }
}

struct BookCollection: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let books: [Book]

    init(_ name: String, _ description: String, _ books: [Book]){
        self.name = name
        self.description = description
        self.books = books
    }
}

private let mysteryBooks = [
    Book("Mystery Book 1"),
    Book("Mystery Book 2"),
    Book("Mystery Book 3"),
    Book("Mystery Book 4"),
    Book("Mystery Book 5"),
    Book("Mystery Book 6"),
]
private let comedyBooks = [
    Book("Comedy Book 1"),
    Book("Comedy Book 2"),
    Book("Comedy Book 3"),
    Book("Comedy Book 4"),
    Book("Comedy Book 5"),
]
private let romanceBooks = [
    Book("Romance Book 1"),
    Book("Romance Book 2"),
    Book("Romance Book 3"),
    Book("Romance Book 4"),
    Book("Romance Book 5"),
    Book("Romance Book 6"),
]
private let scienceFictionBooks = [
    Book("Science Fiction Book 1"),
    Book("Science Fiction Book 2"),
    Book("Science Fiction Book 3"),
    Book("Science Fiction Book 4"),
    Book("Science Fiction Book 5"),
    Book("Science Fiction Book 6"),
]

struct BookCollectionListView: View {
    private let bookCollections = [
        BookCollection("Mystery", "Mystery and detective stories", mysteryBooks),
        BookCollection("Comedy", "Lighthearted stories", comedyBooks),
        BookCollection("Romance", "Romantic stories", romanceBooks),
        BookCollection("Sci-Fi", "Science fiction stories", scienceFictionBooks),
    ]

    var body: some View {
        List {
            ForEach(bookCollections) { collection in
                Section {
                    ForEach(collection.books) { book in
                        Text(book.name)
                    }
                } header: {
                    Text(collection.name)
                } footer: {
                    Text(collection.description)
                }
            }
        }
        .navigationTitle("Book Collections")
    }
}

#Preview {
    BookCollectionListView()
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Book collections") { BookCollectionListView() }
                NavigationLink("Frequently asked questions") { FAQDisclosureView() }
                NavigationLink("Folder outline") { FolderOutlineGroupView() }
            }
            .navigationTitle("Disclosure Examples")
        }
    }
}
