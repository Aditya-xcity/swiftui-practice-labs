//
//  2flags.swift
//  lazyView
//

import SwiftUI

struct FlagGrid: View {
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    var body: some View {
        ScrollView{
            LazyVGrid(columns: columns) {
                ForEach(flags, id: \.self) { flag in
                    VStack{
                        Image(flag.code)
                            .resizable()
                            .frame(width: 200, height: 100)
                            .cornerRadius(20)
                        Text(flag.name)
                            .onAppear {
                                print("\(flag.name)")
                            }
                    }
                    .padding()
                }
                
            }
            .padding()
        }
    }
}

#Preview {
    FlagGrid()
}
