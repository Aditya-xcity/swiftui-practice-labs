//
//  NotesApp.swift
//  data_models
//

import SwiftUI
import SwiftData
@main struct NotesApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
            .modelContainer(for: [Folder.self, Note.self])
    }
}
