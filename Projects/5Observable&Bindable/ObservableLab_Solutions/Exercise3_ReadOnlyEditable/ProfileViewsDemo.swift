//
//  ProfileViewsDemo.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct ProfileViewsDemo: View
{
    @State private var profile = Profile()

    var body: some View
    {
        VStack(spacing: 20)
        {
            AvatarView(profile: profile)
            GreetingView(profile: profile)
            NameEditorView(profile: profile)
            Stepper("Age: \(profile.age)", value: $profile.age, in: 1...120)
        }
        .padding()
    }
}


#Preview
{
    ProfileViewsDemo()
}
