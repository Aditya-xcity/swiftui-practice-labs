//
//  Settings.swift
//  dynamicViewList
//

import SwiftUI

struct Setting: Identifiable {
    var id = UUID()
    var name: String
    init(_ name: String){
        self.name = name
    }
}

struct Settings: View {
    @State var general: [Setting] = [Setting("General"), Setting("Accessibility"), Setting("Action Button"), Setting("Appearance"), Setting("Camera"), Setting("Home Screen & App Library"),
    Setting("Search"), Setting("Siri"), Setting("StandBy")]
    var body: some View {
        NavigationView{
            List {
                Section {
                    HStack{

                        ZStack{
                            Image(systemName: "circle.dotted")
                                .resizable()
                                .frame(width: 70, height: 70)
                                .foregroundStyle(.blue.opacity(0.5))
                                .fontWeight(.light)
                            Image(systemName: "circle.dotted")
                                .resizable()
                                .frame(width: 54, height: 54)
                                .foregroundStyle(.blue.opacity(0.5))
                                .fontWeight(.thin)
                                .rotationEffect(.degrees(45))
                            Image(systemName: "apple.logo")
                                .font(.system(size: 25))
                                .foregroundStyle(.blue)
                                .offset(x: -0.2, y: -1)
                                
                        }
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Apple Account")
                                .font(.title2)
                                .bold()
                            Text("Sign in to access your iCloud data, the App Store, Apple services and more.")
                                .font(.system(size: 13))
                                .foregroundStyle(.gray)
                        }
                    }
                }
                Section {
                    ForEach(general){
                        Text($0.name)
                    }
                }
                
                Section {
                    ForEach(general){
                        Text($0.name)
                    }
                }
            }
            .navigationTitle("Settings")
        }
        
    }
}

#Preview {
    Settings()
}
