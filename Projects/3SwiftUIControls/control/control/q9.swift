//
//  q9.swift
//  control
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("darkMode") private var darkMode = true
    @AppStorage("fontSize") private var fontSize = "Medium"
    @AppStorage("autoLock") private var autoLock = 5

    private let fontSizes = ["Small", "Medium", "Large"]

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            Text("Settings")
                .font(.system(size: 25, weight: .bold))

            HStack {
                Text("Dark mode")
                    .font(.system(size: 18))

                Spacer()

                Toggle("", isOn: $darkMode)
                    .labelsHidden()
                    .tint(Color(red: 0, green: 0.67, blue: 0.49))
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Font size")
                    .font(.system(size: 15))
                    .foregroundColor(.gray)

                HStack(spacing: 0) {
                    ForEach(fontSizes, id: \.self) { size in
                        Button {
                            fontSize = size
                        } label: {
                            Text(size)
                                .font(.system(size: 16, weight: fontSize == size ? .bold : .regular))
                                .foregroundColor(fontSize == size ? .primary : .gray)
                                .frame(maxWidth: .infinity)
                                .frame(height: 42)
                                .background {
                                    if fontSize == size {
                                        RoundedRectangle(cornerRadius: 9)
                                            .fill(Color.white)
                                            .overlay {
                                                RoundedRectangle(cornerRadius: 9)
                                                    .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                                            }
                                    }
                                }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(5)
                .background(Color(red: 0.92, green: 0.91, blue: 0.87))
                .clipShape(RoundedRectangle(cornerRadius: 11))
            }

            Text("Sample text changes size")
                .font(.system(size: fontSize == "Small" ? 15 : fontSize == "Large" ? 24 : 19))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(14)
                .background(Color.gray.opacity(0.09))
                .clipShape(RoundedRectangle(cornerRadius: 11))

            HStack {
                Text("Auto-lock: \(autoLock) min")
                    .font(.system(size: 18))

                Spacer()

                HStack(spacing: 0) {
                    Button {
                        if autoLock > 1 { autoLock -= 1 }
                    } label: {
                        Image(systemName: "minus")
                            .frame(width: 48, height: 46)
                    }

                    Rectangle()
                        .fill(Color.gray.opacity(0.5))
                        .frame(width: 1, height: 34)

                    Button {
                        if autoLock < 60 { autoLock += 1 }
                    } label: {
                        Image(systemName: "plus")
                            .frame(width: 48, height: 46)
                    }
                }
                .foregroundColor(.primary)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 11))
                .overlay {
                    RoundedRectangle(cornerRadius: 11)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                }
            }
            .padding(.top, 12)



            VStack(spacing: 8) {
                Text("Values saved with @AppStorage")
                Text("They survive an app restart")
            }
            .font(.system(size: 15))
            .foregroundColor(.gray)
            .frame(maxWidth: .infinity)
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 26))
        .overlay {
            RoundedRectangle(cornerRadius: 26)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1.5)
        }
        .padding(12)
        .background(Color(red: 0.96, green: 0.955, blue: 0.93))
        .preferredColorScheme(darkMode ? .dark : .light)
    }
}

#Preview {
    SettingsView()
}
