//
//  Calc.swift
//  gridClass
//

import SwiftUI

struct Calc: View {
    var body: some View {
        Grid(alignment: .bottom, horizontalSpacing: 10){
            GridRow{
                Button {
                    
                }
                label: {
                    Image(systemName: "delete.left")
                        .foregroundColor(.white)
                }
                .frame(width: 50, height: 50)
                .background(.gray)
                .foregroundStyle(.white)
                .clipShape(Circle())
                Button{
                    
                }
                label: {
                    Image(systemName: "plus.forwardslash.minus")
                }
                .frame(width: 50, height: 50)
                .background(.gray)
                .foregroundStyle(.white)
                .clipShape(Circle())
                Button{
                    
                }
                label: {
                    Image(systemName: "percent")
                }
                .frame(width: 50, height: 50)
                .background(.gray)
                .foregroundStyle(.white)
                .clipShape(Circle())
                Button{
                    
                }
                label: {
                    Image(systemName: "divide")
                }
                .frame(width: 50, height: 50)
                .background(.orange)
                .foregroundStyle(.white)
                .clipShape(Circle())
                
            }
            GridRow{
                Button("7"){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button("8"){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button("9"){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button{
                    
                }
                label: {
                    Image(systemName: "multiply")
                }
                .frame(width: 50, height: 50)
                .background(.orange)
                .foregroundStyle(.white)
                .clipShape(Circle())
            }
            GridRow{
                Button("4"){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button("5"){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button("6"){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button{
                    
                }
                label: {
                    Image(systemName: "minus")
                }
                .frame(width: 50, height: 50)
                .background(.orange)
                .foregroundStyle(.white)
                .clipShape(Circle())
            }
            GridRow{
                Button("1"){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button("2"){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button("3"){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button{
                    
                }
                label: {
                    Image(systemName: "plus")
                }
                .frame(width: 50, height: 50)
                .background(.orange)
                .foregroundStyle(.white)
                .clipShape(Circle())
            }
            GridRow{
                Button("C"){}
                .frame(width: 50, height: 50)
                .background(Color(red: 65/255, green: 65/255, blue: 65/255))
                .clipShape(Circle())
                Button("0"){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button("."){
                    
                }
                .frame(width: 50, height: 50)
                .background(.white)
                .clipShape(Circle())
                Button{
                    
                }
                label: {
                    Image(systemName: "equal")
                }
                .frame(width: 50, height: 50)
                .background(.orange)
                .foregroundStyle(.white)
                .clipShape(Circle())
            }
        }
    }
}

#Preview{
    Calc()
}
