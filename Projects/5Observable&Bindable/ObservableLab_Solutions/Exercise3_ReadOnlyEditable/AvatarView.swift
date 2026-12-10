//
//  AvatarView.swift
//  ObservableLab_Solutions
//

import SwiftUI

struct AvatarView: View
{
    var profile: Profile

    var body: some View
    {
        let initial = profile.name.first.map { String($0).uppercased() } ?? "?"
        Text(initial)
            .font(.largeTitle.bold())
            .foregroundStyle(.white)
            .frame(width: 64, height: 64)
            .background(Color.blue)
            .clipShape(Circle())
    }
}
