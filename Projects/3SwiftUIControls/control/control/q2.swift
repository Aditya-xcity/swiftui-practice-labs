//
//  q2.swift
//  control
//

import SwiftUI

struct LightView: View {
    @State var light: Bool = true
    var body: some View {
        VStack(alignment: .leading){
            VStack(alignment: .leading, spacing: 20){
                Text("Light switch")
                    .font(.title2)
                    .bold()
                HStack(){
                    Spacer()
                    VStack{
                        Circle()
                            .fill(!light ? .gray: .yellow)
                            .frame(width: 80,height: 80)
                        Text("ON")
                            .bold()
                    }
                    Spacer()
                    VStack{
                        Circle()
                            .fill(light ? .gray: .yellow)
                            .frame(width: 80,height: 80)
                        Text("OFF")
                            .bold()
                    }
                    Spacer()
                }
                Spacer()
                    .frame(height: 30)
                
                    
                Toggle(isOn: $light){
                    Text("Light")
                        .font(.caption)
                }
                   
                
                Text("Circle: Yellow when on, Gray when off")
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            .padding()
            .frame(width: 350, height: 320)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .shadow(radius: 2)
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.gray.opacity(0.1))
        
    }
}

#Preview {
    LightView()
}
