//
//  ListUsingForEach.swift
//  dynamicViewList
//

import SwiftUI

struct ListUsingForEach : View {
    @State var novels: [Book] = [Book("Re:Zero"), Book("Harry Potter"), Book("Lord of the Mysteries")]
    @State var manga: [Book] = [Book("Oshi-no-ko"), Book("Naruto"), Book("Tomodachi Game")]
    var body: some View {
        List {
            Section {
                Text("Novels")
                    .font(.title)
                    .bold()
                ForEach(novels) {
                    Text($0.name)
                }
            }
            Section {
                Text("Manga")
                    .font(.title)
                    .bold()
                ForEach(manga) {
                    Text($0.name)
                }
            }
        }
    }
}

#Preview {
    ListUsingForEach()
}
