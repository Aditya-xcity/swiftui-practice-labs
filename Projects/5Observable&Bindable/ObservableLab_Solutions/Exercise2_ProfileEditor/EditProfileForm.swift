//
//  EditProfileForm.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct EditProfileForm: View
{
    @Bindable var profile: Profile

    var body: some View
    {
        VStack(alignment: .leading, spacing: 16)
        {
            TextField("Name", text: $profile.name)
                .textFieldStyle(.roundedBorder)

            TextField("Email", text: $profile.email)
                .keyboardType(.emailAddress)
                .textFieldStyle(.roundedBorder)

            Stepper("Age: \(profile.age)", value: $profile.age, in: 1...120)

            Toggle("Subscribed", isOn: $profile.isSubscribed)
        }
        .padding()
    }
}
