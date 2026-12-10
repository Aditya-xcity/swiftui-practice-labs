//
//  ObservableLabEnvironmentApp.swift
//  ObservableLab_Solutions
//

import SwiftUI

@main
struct ObservableLabEnvironmentApp: App
{
    @State private var settings = AppSettings()

    var body: some Scene
    {
        WindowGroup
        {
            RootTabView()
                .environment(settings)
        }
    }
}
