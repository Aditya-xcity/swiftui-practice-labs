//
//  jaggedGrid.swift
//  gridClass
//
import SwiftUI

struct JaggedGrid: View {
    var body: some View {
        Grid {
            GridRow {
                Text("Row 1")
                ForEach(0..<2) {
                    _ in Color.red
                }
            }
            GridRow {
                Text("Row 2")
                ForEach(0..<5) {
                    _ in Color.green
                }
            }
            GridRow {
                Text("Row 3")
                ForEach(0..<4) {
                    _ in Color.blue
                }
            }
        }
    }
}

#Preview {
    JaggedGrid()
}
