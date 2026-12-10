import SwiftUI

struct Folder: Identifiable {
    var id = UUID()
    var name: String
    var icon: String
    let subfolders: [Folder]?
}
struct FolderOutlineView: View {

    let folders: [Folder] = [
        Folder(name: "Documents", icon: "doc", subfolders: nil),
        Folder(name: "Notes", icon: "doc.text", subfolders: nil),
        Folder(name: "Projects", icon: "folder", subfolders: nil),
        Folder(name: "Archive", icon: "folder.fill", subfolders: nil),
    ]
    var body: some View {
        List(folders, children: \.subfolders) { folder in
            Label(folder.name, systemImage: folder.icon)
        }
    }
}
#Preview {
    FolderOutlineView()
}
