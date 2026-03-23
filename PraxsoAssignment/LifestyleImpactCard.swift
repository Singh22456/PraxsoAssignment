//
//  LifestyleImpactCard.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct LifestyleImpactCard: View {
    
    let rows: [LifestyleRow]
    @Binding var selectedDuration: String
    
    private let totalBlocks = 9
    private let durations = ["1 month", "2 months", "3 months", "4 months", "6 months"]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            
            HStack {
                Text("Correlation Strength")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.black)
                
                Spacer()
                
                Menu {
                    ForEach(durations, id: \.self) { duration in
                        Button {
                            selectedDuration = duration
                        } label: {
                            if selectedDuration == duration {
                                Label(duration, systemImage: "checkmark")
                            } else {
                                Text(duration)
                            }
                        }
                    }
                } label: {
                    HStack(spacing: 6) {
                        Text(selectedDuration)
                            .font(.system(size: 13))
                            .foregroundColor(.black.opacity(0.55))
                        
                        Image(systemName: "chevron.down")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.black.opacity(0.55))
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color(hex: "#F0EEEE"))
                    )
                }
            }
            
            VStack(alignment: .leading, spacing: 14) {
                ForEach(rows, id: \.id) { row in
                    HStack(spacing: 12) {
                        Text(row.title)
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.black.opacity(0.85))
                            .frame(width: 58, alignment: .leading)
                        
                        GeometryReader { geo in
                            let availableWidth = geo.size.width - CGFloat(totalBlocks - 1) * 8
                            let blockWidth = max(availableWidth / CGFloat(totalBlocks), 16)
                            
                            HStack(spacing: 8) {
                                ForEach(0..<totalBlocks, id: \.self) { index in
                                    RoundedRectangle(cornerRadius: 7, style: .continuous)
                                        .fill(
                                            index < row.activeCount
                                            ? AnyShapeStyle(blockGradient(color: row.color))
                                            : AnyShapeStyle(Color(hex: "#E2E0E0"))
                                        )
                                        .frame(width: blockWidth, height: 34)
                                }
                            }
                        }
                        .frame(height: 34)
                    }
                }
            }
        }
        .padding(20)
        .insightCardStyle()
    }
    
    private func blockGradient(color: Color) -> LinearGradient {
        LinearGradient(
            colors: [
                color.opacity(0.95),
                color.opacity(0.45)
            ],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}

#Preview {
    @Previewable @State var selectedDuration: String = "4 months"
    
    let rows = [
        LifestyleRow(title: "Sleep", activeCount: 7, color: Color(hex: "#BDAFE3")),
        LifestyleRow(title: "Hydrate", activeCount: 3, color: Color(hex: "#E5A3A4")),
        LifestyleRow(title: "Caffeine", activeCount: 5, color: Color(hex: "#8EA49E")),
        LifestyleRow(title: "Exercise", activeCount: 4, color: Color(hex: "#E9C3C7"))
    ]
    
    return LifestyleImpactCard(rows: rows, selectedDuration: $selectedDuration)
}
