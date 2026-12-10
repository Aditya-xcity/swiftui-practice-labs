import SwiftUI

struct Setting: Identifiable {
    var id = UUID()
    var icon: String
    var title: String
}

struct ContentView: View {
    var settingsG1: [Setting] = [
        Setting(icon: "gear", title: "General"), Setting(icon: "accessibility", title: "Accessibility"),
        Setting(icon: "personalhotspot", title: "Action Button"),
        Setting(icon: "sparkles", title: "Apple Intelligence and Siri"),
        Setting(icon: "camera.fill", title: "Camera"),
        Setting(icon: "house.fill", title: "Home Screen & App Library"),
        Setting(icon: "magnifyingglass", title: "Search"),
        Setting(icon: "microphone.fill", title: "StandBy"),
    ]

    var settingsG2: [Setting] = [
        Setting(icon: "iphone.gen3", title: "Screen Time")
    ]

    var settingsG3: [Setting] = [
        Setting(icon: "lock.fill", title: "Privacy & Security"),
        Setting(icon: "key.fill", title: "Passcode"),
    ]

    var settingsG4: [Setting] = [
        Setting(icon: "gamecontroller.fill", title: "Game Center"),
        Setting(icon: "cloud.fill", title: "iCloud"),
    ]

    var settingsG5: [Setting] = [
        Setting(icon: "folder.fill", title: "Apps")
    ]

    var settingsG6: [Setting] = [
        Setting(icon: "hammer.fill", title: "Developer")
    ]

    var body: some View {

        NavigationStack {
            List {
                Section {
                    HStack(spacing: 15) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundStyle(.primary)

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Apple Account")
                                .font(.headline)
                            Text("Sign in to your account")
                                .font(.subheadline)
                                .foregroundStyle(.gray)
                        }
                    }
                } header: {
                    Text("Settings")
                        .font(.title)
                        .bold()
                        .foregroundStyle(.primary)
                }

                Section {
                    ForEach(settingsG1) {
                        setting in
                        NavigationLink {
                            SettingDetailView(title: setting.title)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: setting.icon)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(.primary)

                                Text(setting.title)

                                Spacer()

                            }
                        }
                    }
                }

                Section {
                    ForEach(settingsG2) {
                        setting in
                        NavigationLink {
                            SettingDetailView(title: setting.title)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: setting.icon)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(.primary)

                                Text(setting.title)

                                Spacer()

                            }
                        }
                    }
                }

                Section {
                    ForEach(settingsG3) {
                        setting in
                        NavigationLink {
                            SettingDetailView(title: setting.title)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: setting.icon)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(.primary)

                                Text(setting.title)
                                Spacer()

                            }
                        }
                    }
                }

                Section {
                    ForEach(settingsG4) {
                        setting in
                        NavigationLink {
                            SettingDetailView(title: setting.title)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: setting.icon)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(.primary)

                                Text(setting.title)

                                Spacer()

                            }
                        }
                    }
                }

                Section {
                    ForEach(settingsG5) {
                        setting in
                        NavigationLink {
                            SettingDetailView(title: setting.title)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: setting.icon)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(.primary)

                                Text(setting.title)

                                Spacer()

                            }
                        }
                    }
                }

                Section {
                    ForEach(settingsG6) {
                        setting in
                        NavigationLink {
                            SettingDetailView(title: setting.title)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: setting.icon)
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(.primary)

                                Text(setting.title)

                                Spacer()

                            }
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

struct SettingDetailView: View {
    let title: String
    @State private var isEnabled = true
    var body: some View {
        Form {
            Section(title) { Toggle("Enabled", isOn: $isEnabled) }
            Section { Text("Changes apply to this settings demonstration.").foregroundStyle(.secondary) }
        }
        .navigationTitle(title)
    }
}
