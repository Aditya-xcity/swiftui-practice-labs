//
//  GreetingView.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct GreetingView: View
{
    var profile: Profile

    var body: some View
    {
        Text("Hello, \(profile.name.isEmpty ? "friend" : profile.name)!")
            .font(.title2)
    }
}
