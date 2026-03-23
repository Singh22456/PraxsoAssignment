//
//  StabilitySummaryCard.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct StabilitySummaryCard: View {
    
    let score: Int
    let statusText: String
    let points: [StabilityPoint]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            

            
            VStack(alignment: .leading, spacing: 18) {
                Text("Based on your recent logs and symptom\npatterns.")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(Color.black.opacity(0.55))
                    .lineSpacing(3)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text("Stability Score")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.black)
                    
                    Text("\(score)%")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(.black)
                }
                
                StabilityAreaChart(points: points, statusText: statusText)
                    .frame(height: 250)
                    .padding(.top, 4)
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                LinearGradient(
                    colors: [
                        Color(hex: "#F7F7F7"),
                        Color(hex: "#EFF4F3")
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
            .shadow(color: .black.opacity(0.04), radius: 10, x: 0, y: 4)
        }
    }
}

#Preview {
    StabilitySummaryCard(score: 80, statusText: "Hello", points: [StabilityPoint(month: "Jan", low: 20, mid: 40, high: 60), StabilityPoint(month: "Feb", low: 30, mid: 60, high: 90), StabilityPoint(month: "Mar", low: 40, mid: 70, high: 100)])
}
