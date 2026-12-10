//
//  RootTabView.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct RootTabView: View
{
    @Environment(AppSettings.self) private var settings

    var body: some View
    {
        TabView
        {
            HomeView()
                .tabItem
                {
                    Label("Home", systemImage: "house")
                }

            SettingsView()
                .tabItem
                {
                    Label("Settings", systemImage: "gear")
                }
        }
        .preferredColorScheme(settings.darkMode ? .dark : .light)
    }
}

struct HomeView: View
{
    @Environment(AppSettings.self) private var settings

    var body: some View
    {
        Text("Welcome, \(settings.username)")
            .font(.system(size: 24 * settings.fontScale))
            .padding()
    }
}


#Preview
{
    RootTabView()
        .environment(AppSettings())
}
