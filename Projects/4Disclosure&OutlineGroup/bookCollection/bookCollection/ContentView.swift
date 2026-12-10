//
//  ContentView.swift
//  bookCollection
//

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

var mystery: [Book] = [Book("Mystery Book1"),Book("M2"),Book("M3"),Book("M4"),Book("M5"),Book("M6")]
var comedy: [Book] = [Book("C1"),Book("C2"),Book("C3"),Book("C4"),Book("C5")]
var romance: [Book] = [Book("R1"),Book("R2"),Book("R3"),Book("R4"),Book("R5"),Book("R6")]
var scifi: [Book] = [Book("S1"),Book("S2"),Book("S3"),Book("S4"),Book("S5"),Book("S6")]

struct ContentView: View {
    var bookCollections = [BookCollection("Mystery", "desc", mystery),
                           BookCollection("Comedy", "desc", comedy),
                           BookCollection("Romance", "desc", romance),
                           BookCollection("Sci-Fi", "desc", scifi)]
    var body: some View {
        List {
            ForEach(bookCollections){ bc in
                Section{
                    ForEach(bc.books){
                        Text($0.name)
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
