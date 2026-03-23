//
//  WeightLineChart.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct WeightLineChart: View {
    
    let points: [WeightPoint]
    
    private let yMarks: [Double] = [25, 50, 75]
    private let minY: Double = 25
    private let maxY: Double = 75
    
    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let height = geo.size.height
            
            let leftPadding: CGFloat = 42
            let rightPadding: CGFloat = 10
            let topPadding: CGFloat = 10
            let bottomPadding: CGFloat = 34
            
            let chartWidth = width - leftPadding - rightPadding
            let chartHeight = height - topPadding - bottomPadding
            
            let stepX = chartWidth / CGFloat(max(points.count - 1, 1))
            
            let plotPoints = points.enumerated().map { index, item in
                CGPoint(
                    x: leftPadding + CGFloat(index) * stepX,
                    y: yPosition(item.value, chartHeight: chartHeight, topPadding: topPadding)
                )
            }
            
            ZStack {
                // grid and y labels
                ForEach(yMarks, id: \.self) { mark in
                    let y = yPosition(mark, chartHeight: chartHeight, topPadding: topPadding)
                    
                    Path { path in
                        path.move(to: CGPoint(x: leftPadding, y: y))
                        path.addLine(to: CGPoint(x: width - rightPadding, y: y))
                    }
                    .stroke(Color.black.opacity(0.10), style: StrokeStyle(lineWidth: 1, dash: [4, 5]))
                    
                    Text("\(Int(mark))")
                        .font(.system(size: 11))
                        .foregroundColor(.black.opacity(0.65))
                        .position(x: 18, y: y)
                }
                
                // area
                Path { path in
                    guard let first = plotPoints.first else { return }
                    path.move(to: CGPoint(x: first.x, y: topPadding + chartHeight))
                    path.addLine(to: first)
                    
                    for i in 1..<plotPoints.count {
                        let prev = plotPoints[i - 1]
                        let current = plotPoints[i]
                        let mid = CGPoint(x: (prev.x + current.x) / 2, y: (prev.y + current.y) / 2)
                        path.addQuadCurve(to: mid, control: CGPoint(x: prev.x + stepX / 2, y: prev.y))
                        path.addQuadCurve(to: current, control: CGPoint(x: prev.x + stepX / 2, y: current.y))
                    }
                    
                    path.addLine(to: CGPoint(x: plotPoints.last!.x, y: topPadding + chartHeight))
                    path.closeSubpath()
                }
                .fill(Color(hex: "#EFD7DB").opacity(0.75))
                
                // line
                Path { path in
                    guard let first = plotPoints.first else { return }
                    path.move(to: first)
                    
                    for i in 1..<plotPoints.count {
                        let prev = plotPoints[i - 1]
                        let current = plotPoints[i]
                        let mid = CGPoint(x: (prev.x + current.x) / 2, y: (prev.y + current.y) / 2)
                        path.addQuadCurve(to: mid, control: CGPoint(x: prev.x + stepX / 2, y: prev.y))
                        path.addQuadCurve(to: current, control: CGPoint(x: prev.x + stepX / 2, y: current.y))
                    }
                }
                .stroke(Color(hex: "#E58E93"), lineWidth: 2.4)
                
                // dots + glow
                ForEach(Array(plotPoints.enumerated()), id: \.offset) { _, point in
                    Circle()
                        .fill(Color(hex: "#E58E93").opacity(0.16))
                        .frame(width: 22, height: 22)
                        .position(point)
                    
                    Circle()
                        .fill(Color(hex: "#E58E93"))
                        .frame(width: 10, height: 10)
                        .overlay(
                            Circle().stroke(Color.white, lineWidth: 3)
                        )
                        .position(point)
                }
                
                // x labels
                ForEach(Array(points.enumerated()), id: \.offset) { index, item in
                    let x = leftPadding + CGFloat(index) * stepX
                    Text(item.month)
                        .font(.system(size: 13))
                        .foregroundColor(.black.opacity(0.75))
                        .position(x: x, y: height - 10)
                }
            }
        }
    }
    
    private func yPosition(_ value: Double, chartHeight: CGFloat, topPadding: CGFloat) -> CGFloat {
        let ratio = (value - minY) / (maxY - minY)
        return topPadding + chartHeight - CGFloat(ratio) * chartHeight
    }
}
