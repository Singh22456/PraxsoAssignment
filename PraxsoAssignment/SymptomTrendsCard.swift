//
//  SymptomTrendsCard.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct SymptomTrendsCard: View {
    
    let symptoms: [SymptomItem]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Symptom Trends")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.black)
            
            Text("Compared to last cycle")
                .font(.system(size: 14))
                .foregroundColor(.black.opacity(0.5))
            
            ZStack {
                DonutChartView(symptoms: symptoms)
                    .frame(height: 260)
                
                if symptoms.count >= 4 {
                    bubbleView(for: symptoms[3], x: -92, y: -76)
                    bubbleView(for: symptoms[0], x: 94, y: -58)
                    bubbleView(for: symptoms[2], x: -96, y: 80)
                    bubbleView(for: symptoms[1], x: 72, y: 112)
                }
            }
            .frame(maxWidth: .infinity)
        }
        .padding(20)
        .insightCardStyle()
    }
    
    private func bubbleView(for symptom: SymptomItem, x: CGFloat, y: CGFloat) -> some View {
        VStack(spacing: 2) {
            Text("\(symptom.percentage)%")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.black)
            
            Text(symptom.title)
                .font(.system(size: 12, weight: .regular))
                .foregroundColor(.black)
        }
        .frame(width: 74, height: 74)
        .background(Color.white.opacity(0.95))
        .clipShape(Circle())
        .shadow(color: .black.opacity(0.14), radius: 18, x: 0, y: 10)
        .offset(x: x, y: y)
    }
}

#Preview {
    SymptomTrendsCard(symptoms: [
        SymptomItem(title: "Bloating", percentage: 31, color: Color(hex: "#CFC6EA")),
        SymptomItem(title: "Fatigue", percentage: 21, color: Color(hex: "#E79A9C")),
        SymptomItem(title: "Acne", percentage: 17, color: Color(hex: "#9BB3AD")),
        SymptomItem(title: "Mood", percentage: 30, color: Color(hex: "#EBC9CC"))
    ])
}
