//
//  StabilityAreaChart.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct StabilityAreaChart: View {
    
    let points: [StabilityPoint]
    let statusText: String
    
    private let yLabels: [Double] = [24, 28, 32]
    
    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let height = geo.size.height
            
            let leftPadding: CGFloat = 44
            let rightPadding: CGFloat = 16
            let topPadding: CGFloat = 18
            let bottomPadding: CGFloat = 34
            
            let chartWidth = width - leftPadding - rightPadding
            let chartHeight = height - topPadding - bottomPadding
            
            let selectedIndex = min(2, max(points.count - 1, 0))   // Mar
            let xStep = points.count > 1 ? chartWidth / CGFloat(points.count - 1) : 0
            let selectedX = leftPadding + CGFloat(selectedIndex) * xStep
            
            let minY = yLabels.min() ?? 24
            let maxY = yLabels.max() ?? 32
            
            let yPosition: (Double) -> CGFloat = { value in
                        let progress = (value - minY) / (maxY - minY)
                        return topPadding + chartHeight - (CGFloat(progress) * chartHeight)
                    }
                    
                    let markerY = yPosition(29.2)
            
            ZStack {
                
                // MARK: Y labels
                ForEach(yLabels, id: \.self) { label in
                    let y = yPosition(label)
                    
                    Text("\(Int(label))d")
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(.black.opacity(0.55))
                        .position(x: 18, y: y)
                }
                
                // MARK: Areas
                if points.count >= 2 {
                    areaPath(
                        values: points.map(\.high),
                        in: CGSize(width: chartWidth, height: chartHeight),
                        minY: minY,
                        maxY: maxY,
                        baseline: minY
                    )
                    .fill(Color(hex: "#DCCFF8"))
                    .offset(x: leftPadding, y: topPadding)
                    
                    areaPath(
                        values: points.map(\.mid),
                        in: CGSize(width: chartWidth, height: chartHeight),
                        minY: minY,
                        maxY: maxY,
                        baseline: minY
                    )
                    .fill(Color(hex: "#B7A6E8"))
                    .offset(x: leftPadding, y: topPadding)
                    
                    areaPath(
                        values: points.map(\.low),
                        in: CGSize(width: chartWidth, height: chartHeight),
                        minY: minY,
                        maxY: maxY,
                        baseline: minY
                    )
                    .fill(Color(hex: "#C6BCE2"))
                    .offset(x: leftPadding, y: topPadding)
                }
                
                // MARK: Vertical dashed line
                Path { path in
                    path.move(to: CGPoint(x: selectedX, y: markerY + 14))
                    path.addLine(to: CGPoint(x: selectedX, y: topPadding + chartHeight))
                }
                .stroke(
                    Color(hex: "#7B9488"),
                    style: StrokeStyle(lineWidth: 2, dash: [8, 8], dashPhase: 0)
                )
                
                // MARK: Marker
                Circle()
                    .fill(Color(hex: "#789486"))
                    .frame(width: 16, height: 16)
                    .position(x: selectedX, y: markerY)
                
                // MARK: Tooltip
                StabilityTooltip(text: statusText)
                    .position(x: selectedX, y: markerY - 58)
                
                // MARK: X labels
                if !points.isEmpty {
                    ForEach(Array(points.enumerated()), id: \.offset) { index, point in
                        Text(point.month)
                            .font(.system(size: 13, weight: index == selectedIndex ? .semibold : .regular))
                            .foregroundColor(.black.opacity(index == selectedIndex ? 1 : 0.55))
                            .position(
                                x: leftPadding + CGFloat(index) * xStep,
                                y: height - 10
                            )
                    }
                }
            }
        }
    }
    
    private func areaPath(
        values: [Double],
        in size: CGSize,
        minY: Double,
        maxY: Double,
        baseline: Double
    ) -> Path {
        guard values.count > 1 else { return Path() }
        
        let stepX = size.width / CGFloat(values.count - 1)
        
        func point(_ index: Int, _ value: Double) -> CGPoint {
            let progress = (value - minY) / (maxY - minY)
            let y = size.height - CGFloat(progress) * size.height
            return CGPoint(x: CGFloat(index) * stepX, y: y)
        }
        
        let baselineProgress = (baseline - minY) / (maxY - minY)
        let baselineY = size.height - CGFloat(baselineProgress) * size.height
        
        var path = Path()
        
        path.move(to: CGPoint(x: 0, y: baselineY))
        
        for index in values.indices {
            path.addLine(to: point(index, values[index]))
        }
        
        path.addLine(to: CGPoint(x: CGFloat(values.count - 1) * stepX, y: baselineY))
        path.closeSubpath()
        
        return path
    }
}

private struct StabilityTooltip: View {
    
    let text: String
    
    var body: some View {
        VStack(spacing: 0) {
            Text(text.replacingOccurrences(of: " ", with: "\n"))
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .lineSpacing(2)
                .padding(.horizontal, 18)
                .padding(.vertical, 14)
                .background(Color.black)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            
            TrianglePointer()
                .fill(Color.black)
                .frame(width: 18, height: 10)
                .offset(y: -1)
        }
    }
}

private struct TrianglePointer: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.closeSubpath()
        return path
    }
}

#Preview {
    StabilityAreaChart(
        points: [
            StabilityPoint(month: "Jan", low: 24.0, mid: 24.0, high: 24.0),
            StabilityPoint(month: "Feb", low: 24.2, mid: 25.3, high: 26.4),
            StabilityPoint(month: "Mar", low: 24.8, mid: 26.2, high: 28.6),
            StabilityPoint(month: "Apr", low: 25.4, mid: 28.4, high: 32.0)
        ],
        statusText: "Stability Improving"
    )
    .frame(height: 230)
    .padding()
    .background(Color.white)
}
