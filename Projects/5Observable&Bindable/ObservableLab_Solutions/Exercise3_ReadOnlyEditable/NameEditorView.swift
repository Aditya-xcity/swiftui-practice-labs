//
//  NameEditorView.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct NameEditorView: View
{
    @Bindable var profile: Profile

    var body: some View
    {
        TextField("Name", text: $profile.name)
            .textFieldStyle(.roundedBorder)
    }
}
