//
//  ProfileScreen.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct ProfileScreen: View
{
    @State private var profile = Profile()

    var body: some View
    {
        NavigationStack
        {
            ScrollView
            {
                VStack(spacing: 20)
                {
                    EditProfileForm(profile: profile)

                    VStack(alignment: .leading, spacing: 10)
                    {
                        Text("Profile Summary")
                            .font(.title2.bold())

                        Text("Name: \(profile.name.isEmpty ? "Not entered" : profile.name)")
                        Text("Email: \(profile.email.isEmpty ? "Not entered" : profile.email)")
                        Text("Age: \(profile.age)")
                        Text("Subscribed: \(profile.isSubscribed ? "Yes" : "No")")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.gray.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .padding(.horizontal)

                    Button("Save")
                    {
                        print("Profile saved: \(profile.name), \(profile.email)")
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(!profile.isValid)
                    .padding(.bottom)
                }
            }
            .navigationTitle("Profile Editor")
        }
    }
}


#Preview
{
    ProfileScreen()
}
