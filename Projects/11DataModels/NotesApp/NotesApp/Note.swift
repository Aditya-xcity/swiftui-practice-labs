//
//  Note.swift
//  NotesApp
//
import SwiftUI

struct Note: Identifiable {
    var id: String {
        title + subtitle + description
    }
    var title: String
    var subtitle: String
    var description: String
    static let sampleNotes: [Note] = [
        Note(title: "Title 1", subtitle: "Subtitle 1", description: "Descripton 1"),
        Note(title: "Title 2", subtitle: "Subtitle 2", description: "Descripton 2"),
        Note(title: "Title 3", subtitle: "Subtitle 3", description: "Descripton 3"),
        Note(title: "Title 4", subtitle: "Subtitle 4", description: "Descripton 4"),
        Note(title: "Title 5", subtitle: "Subtitle 5", description: "Descripton 5")
    ]
}
