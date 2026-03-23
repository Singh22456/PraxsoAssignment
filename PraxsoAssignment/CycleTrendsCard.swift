//
//  CycleTrendsCard.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct CycleTrendsCard: View {
    
    let months: [CycleMonth]
    
    @State private var startIndex: Int = 0
    
    private let visibleCount = 5
    private let cardHeight: CGFloat = 262
    private let chartHeight: CGFloat = 178
    
    private var visibleMonths: [CycleMonth] {
        guard !months.isEmpty else { return [] }
        let endIndex = min(startIndex + visibleCount, months.count)
        return Array(months[startIndex..<endIndex])
    }
    
    private var canGoLeft: Bool {
        startIndex > 0
    }
    
    private var canGoRight: Bool {
        startIndex + visibleCount < months.count
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
        
            ZStack {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color(hex: "#F7F7F7"))
                
                chartBackground
                
                HStack(spacing: 0) {
                    arrowButton(
                        systemName: "chevron.left",
                        isEnabled: canGoLeft
                    ) {
                        withAnimation(.easeInOut(duration: 0.22)) {
                            startIndex = max(0, startIndex - 1)
                        }
                    }
                    .frame(width: 42)
                    
                    chartContent
                    
                    arrowButton(
                        systemName: "chevron.right",
                        isEnabled: canGoRight
                    ) {
                        withAnimation(.easeInOut(duration: 0.22)) {
                            startIndex = min(months.count - visibleCount, startIndex + 1)
                        }
                    }
                    .frame(width: 42)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 18)
            }
            .frame(height: cardHeight)
        }
    }
    
    private var chartBackground: some View {
        VStack(spacing: 0) {
            Spacer()
            dashedLine
            Spacer()
            dashedLine
            Spacer()
            dashedLine
            Spacer()
        }
        .padding(.horizontal, 68)
        .padding(.vertical, 40)
    }
    
    private var chartContent: some View {
        HStack(alignment: .bottom, spacing: 0) {
            ForEach(visibleMonths) { month in
                VStack(spacing: 10) {
                    Text("\(month.totalDays)")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.black)
                    
                    CycleColumn(month: month)
                        .frame(width: 28, height: chartHeight)
                    
                    Text(month.month)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(.black)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .frame(maxWidth: .infinity)
    }
    
    private var dashedLine: some View {
        Rectangle()
            .fill(Color.clear)
            .frame(height: 1)
            .overlay(
                Rectangle()
                    .fill(Color.black.opacity(0.10))
                    .frame(height: 1)
                    .mask(
                        HStack(spacing: 6) {
                            ForEach(0..<80, id: \.self) { _ in
                                Rectangle()
                                    .frame(width: 7, height: 1)
                            }
                        }
                    )
            )
    }
    
    private func arrowButton(
        systemName: String,
        isEnabled: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .stroke(Color(hex: "#B7A6DE"), lineWidth: 1.8)
                    .frame(width: 34, height: 34)
                
                Image(systemName: systemName)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(Color(hex: "#B7A6DE"))
            }
            .opacity(isEnabled ? 1.0 : 0.45)
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
    }
}

struct CycleColumn: View {
    
    let month: CycleMonth
    
    var body: some View {
        GeometryReader { geo in
            let height = geo.size.height
            let width = geo.size.width
            let total = max(CGFloat(month.totalDays), 1)
            
            let barWidth: CGFloat = 28
            let baseHeight = height
            
            let periodHeight = max((CGFloat(month.periodLength) / total) * baseHeight, 30)
            let periodCenterY = baseHeight - ((CGFloat(month.periodStart) / total) * baseHeight) - (periodHeight / 2)
            
            let ovulationHeight: CGFloat = 52
            let ovulationCenterY = baseHeight - ((CGFloat(month.ovulationDay) / total) * baseHeight)
            
            ZStack {
                Capsule()
                    .fill(Color(hex: "#B2A6D8"))
                    .frame(width: barWidth, height: baseHeight)
                
                Capsule()
                    .fill(Color(hex: "#E39393"))
                    .frame(width: barWidth, height: periodHeight)
                    .position(x: width / 2, y: clamped(periodCenterY, min: periodHeight / 2, max: baseHeight - periodHeight / 2))
                
                Capsule()
                    .fill(Color(hex: "#728E82"))
                    .frame(width: barWidth, height: ovulationHeight)
                    .position(x: width / 2, y: clamped(ovulationCenterY, min: ovulationHeight / 2, max: baseHeight - ovulationHeight / 2))
                
                Image(systemName: "drop")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white)
                    .position(
                        x: width / 2,
                        y: clamped(periodCenterY, min: periodHeight / 2, max: baseHeight - periodHeight / 2)
                    )
                
                Image(systemName: "sun.max")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white)
                    .position(
                        x: width / 2,
                        y: clamped(ovulationCenterY, min: ovulationHeight / 2, max: baseHeight - ovulationHeight / 2)
                    )
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
    
    private func clamped(_ value: CGFloat, min: CGFloat, max: CGFloat) -> CGFloat {
        Swift.max(min, Swift.min(value, max))
    }
}

#Preview {
    CycleTrendsCard(months: [
        CycleMonth(month: "Jan", totalDays: 28, periodStart: 2, periodLength: 5, ovulationDay: 16),
        CycleMonth(month: "Feb", totalDays: 30, periodStart: 5, periodLength: 5, ovulationDay: 20),
        CycleMonth(month: "Mar", totalDays: 28, periodStart: 5, periodLength: 5, ovulationDay: 18),
        CycleMonth(month: "Apr", totalDays: 32, periodStart: 5, periodLength: 5, ovulationDay: 21),
        CycleMonth(month: "May", totalDays: 28, periodStart: 5, periodLength: 5, ovulationDay: 18),
        CycleMonth(month: "Jun", totalDays: 28, periodStart: 2, periodLength: 5, ovulationDay: 16)
    ])
    .padding()
    .background(Color.white)
}
