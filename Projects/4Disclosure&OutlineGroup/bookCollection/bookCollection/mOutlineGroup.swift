//
//  mOutlineGroup.swift
//  bookCollection
//

import SwiftUI

struct Folder: Identifiable {
    var id = UUID()
    var name: String
    var icon: String
    let subFolders: [Folder]?
    init(_ name: String, _ icon: String, _ subFolders: [Folder]?){
        self.name = name
        self.icon = icon
        self.subFolders = subFolders
    }
}

let ass1 = Folder("Assignment1","folder",nil)
let ass2 = Folder("Assignment2","folder",nil)
let ass3 = Folder("Assignment3","folder",nil)
let ass4 = Folder("Assignment4","folder",nil)
let midSem = Folder("MidSem","folder",nil)
let notes = Folder("Notes","folder",nil)


struct mOutlineGroup: View {
    let folders: [Folder] = [Folder("Playgrounds","swift",[ass1,ass2,ass3,ass4]),
                             Folder("OS","macbook",[ass1,midSem]),
                             Folder("DBMS","square.stack.3d.up.fill",[notes,midSem]),
                             Folder("CEC","keyboard",nil),
                             Folder("System Design","desktopcomputer",nil)]
    
    var body: some View {
        List{
            OutlineGroup(folders, children: \.subFolders){ folder in
                Label(folder.name, systemImage: folder.icon)
                
            }
        }
    }
}

#Preview {
    mOutlineGroup()
}
