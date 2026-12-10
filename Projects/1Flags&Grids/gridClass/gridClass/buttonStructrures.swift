//
//  buttonStructrures.swift
//  gridClass
//

import SwiftUI

struct TxtBtn: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(width: 50, height: 50)
            .background(Color(red: 65/255, green: 65/255, blue: 65/255))
            .clipShape(Circle())
    }
}
