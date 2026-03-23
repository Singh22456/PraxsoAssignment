//
//  Data_Model.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI
import Combine

struct StabilityPoint: Identifiable {
    let id = UUID()
    let month: String
    let low: Double
    let mid: Double
    let high: Double
}

struct CycleMonth: Identifiable {
    let id = UUID()
    let month: String
    let totalDays: Int
    let periodStart: Int
    let periodLength: Int
    let ovulationDay: Int
}

struct WeightPoint: Identifiable {
    let id = UUID()
    let month: String
    let value: Double
}

struct SymptomItem: Identifiable {
    let id = UUID()
    let title: String
    let percentage: Int
    let color: Color
}

struct LifestyleRow: Identifiable {
    let id = UUID()
    let title: String
    let activeCount: Int
    let color: Color
}

enum InsightsTab: String, CaseIterable {
    case home
    case track
    case insights
}


final class InsightsViewModel: ObservableObject {
    
    @Published var selectedWeightTab: String = "Monthly"
    @Published var selectedLifestyleDuration: String = "4 months"
    @Published var selectedTab: InsightsTab = .insights
    
    let stabilityScore: Int = 78
    let stabilityStatus: String = "Stability\nImproving"
    
    var stabilityPoints = [
        StabilityPoint(month: "Jan", low: 24.0, mid: 24.0, high: 24.0),
        StabilityPoint(month: "Feb", low: 24.1, mid: 24.6, high: 25.4),
        StabilityPoint(month: "Mar", low: 24.8, mid: 25.9, high: 27.6),
        StabilityPoint(month: "Apr", low: 25.4, mid: 28.1, high: 31.2)
    ]
    
    let cycleMonths: [CycleMonth] = [
        CycleMonth(month: "Jan", totalDays: 28, periodStart: 2, periodLength: 6, ovulationDay: 17),
        CycleMonth(month: "Feb", totalDays: 30, periodStart: 5, periodLength: 6, ovulationDay: 20),
        CycleMonth(month: "Mar", totalDays: 28, periodStart: 5, periodLength: 6, ovulationDay: 18),
        CycleMonth(month: "Apr", totalDays: 32, periodStart: 5, periodLength: 6, ovulationDay: 20),
        CycleMonth(month: "May", totalDays: 28, periodStart: 5, periodLength: 6, ovulationDay: 18),
        CycleMonth(month: "Jun", totalDays: 28, periodStart: 2, periodLength: 6, ovulationDay: 17)
    ]
    
    let weightPoints: [WeightPoint] = [
        WeightPoint(month: "Jan", value: 31),
        WeightPoint(month: "Feb", value: 44),
        WeightPoint(month: "Mar", value: 36),
        WeightPoint(month: "Apr", value: 70),
        WeightPoint(month: "May", value: 55)
    ]
    
    let symptoms: [SymptomItem] = [
        SymptomItem(title: "Bloating", percentage: 31, color: Color(hex: "#CFC6EA")),
        SymptomItem(title: "Fatigue", percentage: 21, color: Color(hex: "#E79A9C")),
        SymptomItem(title: "Acne", percentage: 17, color: Color(hex: "#9BB3AD")),
        SymptomItem(title: "Mood", percentage: 30, color: Color(hex: "#EBC9CC"))
    ]
    
    let lifestyleRows: [LifestyleRow] = [
        LifestyleRow(title: "Sleep", activeCount: 7, color: Color(hex: "#BDAFE3")),
        LifestyleRow(title: "Hydrate", activeCount: 3, color: Color(hex: "#E5A3A4")),
        LifestyleRow(title: "Caffeine", activeCount: 5, color: Color(hex: "#8EA49E")),
        LifestyleRow(title: "Exercise", activeCount: 4, color: Color(hex: "#E9C3C7"))
    ]
    @Published var monthlyWeightPoints: [WeightPoint] = [
            WeightPoint(month: "Jan", value: 31),
            WeightPoint(month: "Feb", value: 44),
            WeightPoint(month: "Mar", value: 36),
            WeightPoint(month: "Apr", value: 70),
            WeightPoint(month: "May", value: 55)
        ]
    @Published var weeklyWeightPoints: [WeightPoint] = [
            WeightPoint(month: "W1", value: 54),
            WeightPoint(month: "W2", value: 52),
            WeightPoint(month: "W3", value: 53),
            WeightPoint(month: "W4", value: 51),
            WeightPoint(month: "W5", value: 50)
        ]
}
