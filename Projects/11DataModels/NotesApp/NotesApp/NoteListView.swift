//
//  NoteListView.swift
//  NotesApp
//

import SwiftUI

struct NoteListView: View {
    var notes = Note.sampleNotes
    var body: some View {
        NavigationStack {
            List {
                ForEach(notes) { note in
                    NavigationLink {
                        NoteDetailView(note: note)
                    } label: {
                        NoteRowView(note: note)
                    }
                }
                .navigationTitle("My Notes")
            }
        }
    }
}
