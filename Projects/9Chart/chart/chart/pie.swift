//
//  pie.swift
//  chart
//
import Charts
import SwiftUI

struct PieTry: View {
    var body: some View {
        Chart {
            SectorMark(angle: .value("Amount",25), innerRadius: .ratio(0.6))
                .foregroundStyle(.red)
            SectorMark(angle: .value("Amount",15), innerRadius: .ratio(0.6))
                .foregroundStyle(.green)
            SectorMark(angle: .value("Amount",10), innerRadius: .ratio(0.6))
            SectorMark(angle: .value("Amount",65), innerRadius: .ratio(0.6))
                .foregroundStyle(.yellow)
        }
    }
}

#Preview {
    PieTry()
}
