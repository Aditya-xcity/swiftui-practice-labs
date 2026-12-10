//
//  Models.swift
//  data_models
//

import Foundation
import SwiftData
@Model final class Folder {
    var name: String
    @Relationship(deleteRule: .cascade, inverse: \Note.folder)
    var notes: [Note] = []
    init(name: String) { self.name = name }
}
@Model final class Note {
    var title: String
    var content: String
    var folder: Folder?
    init(title: String, content: String = "") {
        self.title = title
        self.content = content
    }
}
