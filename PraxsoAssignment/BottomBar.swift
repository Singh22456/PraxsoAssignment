//
//  BottomBar.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct BottomBar: View {
    
    @Binding var selectedTab: InsightsTab
    
    var body: some View {
        HStack(alignment: .center, spacing: 18) {
            HStack(spacing: 0) {
                bottomItem(icon: "house.fill", title: "Home", tab: .home)
                bottomItem(icon: "clock", title: "Track", tab: .track)
                bottomItem(icon: "chart.bar.fill", title: "Insights", tab: .insights)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 84)
            .background(
                Capsule(style: .continuous)
                    .fill(Color.white.opacity(0.96))
                    .shadow(color: .black.opacity(0.06), radius: 16, x: 0, y: 8)
            )
            
            plusButton
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }
    
    private var plusButton: some View {
        Button {
            
        } label: {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.96))
                    .frame(width: 84, height: 84)
                    .shadow(color: .black.opacity(0.06), radius: 16, x: 0, y: 8)
                
                Image(systemName: "plus")
                    .font(.system(size: 34, weight: .light))
                    .foregroundColor(Color.black.opacity(0.42))
            }
        }
        .buttonStyle(.plain)
    }
    
    private func bottomItem(icon: String, title: String, tab: InsightsTab) -> some View {
        Button {
            selectedTab = tab
        } label: {
            VStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: tab == .insights ? 25 : 23, weight: .medium))
                    .foregroundColor(selectedTab == tab ? .black : Color.black.opacity(0.38))
                
                Text(title)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundColor(selectedTab == tab ? .black : Color.black.opacity(0.38))
            }
            .frame(maxWidth: .infinity)
            .frame(height: 84)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
