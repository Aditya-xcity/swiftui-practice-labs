//
//  ContentView.swift
//  dynamicViewList
//

import SwiftUI

struct Book: Identifiable {
    var id = UUID()
    var name: String
    init (_ name: String){
        self.name = name
    }
}

struct ContentView: View {
    @State private var bookName: String = ""
    @State var books: [Book] = [Book("Re:Zero"), Book("Harry Potter"), Book("Life of Pie")]
    var body: some View {
        Text("Books")
            .font(.title)
            .bold()
        List(books) {
            book in
            Text(book.name)
        }
        TextField("Enter book name", text: $bookName)
            .padding()
            .onSubmit() {
                books.append(Book(bookName))
            }
    }
}

#Preview {
    ContentView()
}
