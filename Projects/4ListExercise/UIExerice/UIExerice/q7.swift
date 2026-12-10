//
//  q7.swift
//  UIExerice
//

import SwiftUI

struct Topper: Identifiable {
    var id = UUID()
    var name: String
    var percentage: Double
    init(_ name: String, _ percentage: Double){
        self.name = name
        self.percentage = percentage
    }
}

struct ControlledExpansion: View {
    @State var isExpanded: Bool = false
    let toppers: [Topper] = [Topper("Hrishabh Singh Negi", 96.7),
                             Topper("Lakshya Singhal", 93.2),
                             Topper("Priyanshu Sharma", 89.9)]
    
    var body: some View {
        NavigationView{
            List{
                Section{
                    
                    DisclosureGroup(isExpanded: $isExpanded){
                        ForEach(toppers){ topper in
                            HStack{
                                Text(topper.name)
                                Spacer()
                                Text(String(format: "%.2f", topper.percentage)+"%")
                                    .foregroundStyle(.gray)
                            }
                        }
                    } label: {
                        Text("Class Toppers")
                    }
                    
                } footer: {
                    Text("Currently: " + (isExpanded ? "Expanded" : "Collapsed"))
                }
                
                Section{
                    Button(){
                        isExpanded = true
                    } label: {
                        Text("Expand")
                    }
                    Button(){
                        isExpanded = false
                    } label: {
                        Text("Collapse")
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Toppers")
        }
    }
}

#Preview {
    ControlledExpansion()
}
