//
//  TodayView.swift
//  tabb
//

import SwiftUI

struct TodayView: View {
    @State private var showProfileSheet = false
    var body: some View {
        NavigationStack{
            List{
                NavigationLink("Featured Story") {
                    TodayDetailView()
                }
            }
            .navigationTitle("Today")
            .toolbar {
                Button {
                    showProfileSheet.toggle()
                } label: {
                    Image(systemName: "person.crop.circle")
                }
            }
            .sheet(isPresented: $showProfileSheet){
                ProfileView()
            }
        }
    }
}

struct TodayDetailView: View {
    var body: some View {
        Text("Today Detail")
            .font(.largeTitle)
            .navigationTitle("Story")
    }
}

#Preview {
    TodayView()
}
