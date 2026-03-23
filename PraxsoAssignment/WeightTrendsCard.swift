//
//  WeightTrendsCard.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct WeightTrendsCard: View {
    
    @Binding var selectedTab: String
    let monthlyPoints: [WeightPoint]
    let weeklyPoints: [WeightPoint]
    
    private let tabs = ["Monthly", "Weekly"]
    
    private var displayedPoints: [WeightPoint] {
        selectedTab == "Weekly" ? weeklyPoints : monthlyPoints
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Your weight")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.black)
                    
                    Text("in kg")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(.black.opacity(0.5))
                }
                
                Spacer()
                
                HStack(spacing: 8) {
                    ForEach(tabs, id: \.self) { tab in
                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                selectedTab = tab
                            }
                        } label: {
                            Text(tab)
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(selectedTab == tab ? .white : .black.opacity(0.5))
                                .padding(.horizontal, 14)
                                .padding(.vertical, 10)
                                .background(
                                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                                        .fill(selectedTab == tab ? Color.black : Color(hex: "#F0EEEE"))
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            
            WeightLineChart(points: displayedPoints)
                .frame(height: 220)
                .animation(.easeInOut(duration: 0.25), value: selectedTab)
        }
        .padding(20)
        .insightCardStyle()
    }
}

#Preview {
    @Previewable @State var selectedTab: String = "Monthly"
    
    let monthlyPoints = [
        WeightPoint(month: "Jan", value: 31),
        WeightPoint(month: "Feb", value: 44),
        WeightPoint(month: "Mar", value: 36),
        WeightPoint(month: "Apr", value: 70),
        WeightPoint(month: "May", value: 55)
    ]
    
    let weeklyPoints = [
        WeightPoint(month: "W1", value: 54),
        WeightPoint(month: "W2", value: 52),
        WeightPoint(month: "W3", value: 53),
        WeightPoint(month: "W4", value: 51),
        WeightPoint(month: "W5", value: 50)
    ]
    
    return WeightTrendsCard(
        selectedTab: $selectedTab,
        monthlyPoints: monthlyPoints,
        weeklyPoints: weeklyPoints
    )
}
