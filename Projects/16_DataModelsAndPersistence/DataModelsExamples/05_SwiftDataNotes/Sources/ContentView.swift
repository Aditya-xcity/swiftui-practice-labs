import SwiftData
import SwiftUI

struct ContentView: View {
    @State private var searchText = ""
    var body: some View {
        NavigationStack {
            FolderListView(searchText: searchText)
                .navigationTitle("Folders")
                .searchable(text: $searchText)
        }
    }
}
struct FolderListView: View {
    @Environment(\.modelContext) private var context
    @Query private var folders: [Folder]
    init(searchText: String) {
        _folders = Query(
            filter: #Predicate<Folder> { folder in
                searchText.isEmpty || folder.name.localizedStandardContains(searchText)
            }, sort: \Folder.name)
    }
    var body: some View {
        List {
            ForEach(folders) { folder in
                NavigationLink(folder.name) { FolderDetailView(folder: folder) }
            }.onDelete { offsets in
                for index in offsets { context.delete(folders[index]) }
            }
        }.toolbar {
            Button("Add") { context.insert(Folder(name: "New folder")) }
        }
    }
}
struct FolderDetailView: View {
    @Environment(\.modelContext) private var context
    @Bindable var folder: Folder
    var body: some View {
        Form {
            TextField("Folder name", text: $folder.name)
            Section("Notes") {
                ForEach(folder.notes) { note in
                    NavigationLink(note.title) { NoteDetailView(note: note) }
                }.onDelete { offsets in
                    let selectedNotes = offsets.map { folder.notes[$0] }
                    for note in selectedNotes { context.delete(note) }
                }
            }
        }.navigationTitle(folder.name)
            .toolbar {
                Button("Add note") {
                    let note = Note(title: "New note")
                    context.insert(note)
                    note.folder = folder
                }
            }
    }
}
struct NoteDetailView: View {
    @Bindable var note: Note
    var body: some View {
        Form {
            TextField("Title", text: $note.title)
            TextEditor(text: $note.content).frame(minHeight: 150)
        }.navigationTitle("Edit Note")
    }
}
