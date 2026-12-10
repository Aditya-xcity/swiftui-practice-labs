//
//  SettingsView.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct SettingsView: View
{
    @Environment(AppSettings.self) private var settings

    var body: some View
    {
        @Bindable var settings = settings

        Form
        {
            TextField("Username", text: $settings.username)
            Toggle("Dark mode", isOn: $settings.darkMode)
            Slider(value: $settings.fontScale, in: 0.8...2.0)
            Text("Font scale: \(settings.fontScale, specifier: "%.1f")")
        }
        .navigationTitle("Settings")
    }
}
