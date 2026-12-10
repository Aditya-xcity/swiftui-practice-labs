//
//  NoteDetailView.swift
//  NotesApp
//

import SwiftUI

struct NoteDetailView: View {
    var note: Note
    var body: some View {
        List {
            Section {
                Text(note.subtitle)
                    .font(.title)
                Text(note.description)
                    .font(.title3)
                    .multilineTextAlignment(.leading)
            }
            .listRowSeparator(.hidden)
        }
        .navigationTitle("Title")
    }
}
