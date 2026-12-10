//
//  NoteRowView.swift
//  NotesApp
//

import SwiftUI

struct NoteRowView: View {
    var note: Note
    var body: some View {
        HStack{
            Image(systemName: "rectangle.fill")
                .font(.largeTitle)
            VStack(alignment: .leading) {
                Text(note.title)
                    .font(.headline)
                Text(note.subtitle)
                    .font(.subheadline)
            }
        }
    }
}
