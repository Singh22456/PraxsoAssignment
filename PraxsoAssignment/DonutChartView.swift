//
//  DonutChartView.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct DonutChartView: View {
    
    let symptoms: [SymptomItem]
    
    var body: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height)
            let lineWidth = min(size * 0.24, 58)
            let radius = size / 2 - lineWidth / 2
            
            ZStack {
                ForEach(Array(symptoms.enumerated()), id: \.offset) { index, item in
                    let start = startAngle(for: index)
                    let end = endAngle(for: index)
                    
                    DonutSegment(
                        startAngle: start,
                        endAngle: end,
                        lineWidth: lineWidth
                    )
                    .stroke(item.color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .butt))
                }
                
                Circle()
                    .fill(Color(hex: "#F7F7F7"))
                    .frame(width: radius * 2 - 10, height: radius * 2 - 10)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
    
    private func startAngle(for index: Int) -> Angle {
        let total = symptoms.reduce(0) { $0 + $1.percentage }
        let previous = symptoms.prefix(index).reduce(0) { $0 + $1.percentage }
        let degrees = (Double(previous) / Double(total)) * 360 - 90
        return .degrees(degrees)
    }
    
    private func endAngle(for index: Int) -> Angle {
        let total = symptoms.reduce(0) { $0 + $1.percentage }
        let current = symptoms.prefix(index + 1).reduce(0) { $0 + $1.percentage }
        let degrees = (Double(current) / Double(total)) * 360 - 90
        return .degrees(degrees)
    }
}

struct DonutSegment: Shape {
    let startAngle: Angle
    let endAngle: Angle
    let lineWidth: CGFloat
    
    func path(in rect: CGRect) -> Path {
        let radius = min(rect.width, rect.height) / 2 - lineWidth / 2
        let center = CGPoint(x: rect.midX, y: rect.midY)
        
        var path = Path()
        path.addArc(
            center: center,
            radius: radius,
            startAngle: startAngle,
            endAngle: endAngle,
            clockwise: false
        )
        return path
    }
}
