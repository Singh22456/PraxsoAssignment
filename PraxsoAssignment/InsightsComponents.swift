//
//  InsightsComponents.swift
//  PraxsoAssignment
//
//  Created by Brahmjot Singh Tatla on 23/03/26.
//

import SwiftUI

struct FourDotLogo: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(Color(hex: "#A99AD8"))
                .frame(width: 10, height: 10)
                .offset(x: -6, y: -6)
            
            Circle()
                .fill(Color(hex: "#D8D3E6"))
                .frame(width: 10, height: 10)
                .offset(x: 6, y: -6)
            
            Circle()
                .fill(Color(hex: "#D3CCEA"))
                .frame(width: 10, height: 10)
                .offset(x: -6, y: 6)
            
            Circle()
                .fill(Color(hex: "#B7A8DD"))
                .frame(width: 10, height: 10)
                .offset(x: 6, y: 6)
        }
        .frame(width: 28, height: 28)
    }
}

struct InsightCardBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Color(hex: "#F7F7F7"))
                    .shadow(color: .black.opacity(0.04), radius: 10, x: 0, y: 4)
            )
    }
}

extension View {
    func insightCardStyle() -> some View {
        modifier(InsightCardBackground())
    }
}

#Preview {
    FourDotLogo()
}
