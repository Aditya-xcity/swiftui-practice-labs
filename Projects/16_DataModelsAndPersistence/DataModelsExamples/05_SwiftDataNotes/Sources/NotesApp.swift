import SwiftData
import SwiftUI

@main struct NotesApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
            .modelContainer(for: [Folder.self, Note.self])
    }
}
