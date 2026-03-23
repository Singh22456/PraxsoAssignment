//
//  ContentView.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct InsightsView: View {
    
    @StateObject private var viewModel = InsightsViewModel()
    
    private let backgroundColor = Color(hex: "#F3F1F1")
    
    var body: some View {
        NavigationStack {
            GeometryReader { proxy in
                ZStack(alignment: .bottom) {
                    backgroundLayer
                        .ignoresSafeArea()
                    
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 22) {
                            sectionTitle("Stability Summary")
                            
                            StabilitySummaryCard(
                                score: viewModel.stabilityScore,
                                statusText: viewModel.stabilityStatus,
                                points: viewModel.stabilityPoints
                            )
                            
                            sectionTitle("Cycle Trends")
                            CycleTrendsCard(months: viewModel.cycleMonths)
                            
                            sectionTitle("Body & Metabolic Trends")
                            WeightTrendsCard(
                                selectedTab: $viewModel.selectedWeightTab,
                                monthlyPoints: viewModel.monthlyWeightPoints,
                                weeklyPoints: viewModel.weeklyWeightPoints
                            )
                            
                            sectionTitle("Body Signals")
                            SymptomTrendsCard(symptoms: viewModel.symptoms)
                            
                            sectionTitle("Lifestyle Impact")
                            LifestyleImpactCard(
                                rows: viewModel.lifestyleRows,
                                selectedDuration: $viewModel.selectedLifestyleDuration
                            )
                            
                            Color.clear.frame(height: 120)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                        .padding(.bottom)
                    }
                    
                    BottomBar(selectedTab: $viewModel.selectedTab)
                        .padding(.horizontal, 24)
                        .padding(.bottom, max(proxy.safeAreaInsets.bottom, 14))
                }
            }
            .navigationTitle("Insights")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    FourDotLogo()
                }
            }
            .toolbarBackground(.hidden, for: .navigationBar)
        }
    }
    
    private var backgroundLayer: some View {
        ZStack {
            backgroundColor
            
            LinearGradient(
                colors: [
                    Color(hex: "#F3F1F1"),
                    Color(hex: "#F6EDEE").opacity(0.85),
                    Color(hex: "#EEF2F0").opacity(0.85)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }
    
    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 17, weight: .semibold))
            .foregroundColor(.black)
    }
}

#Preview {
    InsightsView()
}
