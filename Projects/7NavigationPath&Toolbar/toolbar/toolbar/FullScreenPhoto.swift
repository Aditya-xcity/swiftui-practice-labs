//
//  FullScreenPhoto.swift
//  toolbar
//

import SwiftUI

struct FullScreenPhoto: View {
    @State var hideBar = false
    var body: some View {
        NavigationStack{
            Image(systemName: "mountain.2.fill")
                .resizable()
                .scaledToFit()
                .padding(40)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.black)
                .onTapGesture{
                    withAnimation {
                        hideBar.toggle()
                    }
                }
                .toolbar(hideBar ? .hidden : .visible, for: .navigationBar)
                .toolbar(hideBar ? .hidden : .visible, for: .tabBar)
                .statusBarHidden(hideBar)
                .navigationTitle("Photo")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}



#Preview {
    FullScreenPhoto()
}
