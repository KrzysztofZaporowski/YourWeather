//
//  GridComponent.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 03/12/2026.
//

import SwiftUI

struct GridComponent: View {
    let title: String
    let value: String
    let icon: String
    let height: CGFloat
    let shape = RoundedRectangle(cornerRadius: 20, style: .continuous)
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.headline)
                .padding(.leading, 18)
            HStack {
                Text(value)
                    .font(.subheadline)
                Image(systemName: icon)
            }
            .padding(.leading, 18)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: height)
        .background(.ultraThinMaterial, in: shape)
        .overlay(
            shape.strokeBorder(
                LinearGradient(
                    colors: [.white.opacity(0.6), .white.opacity(0.1)],
                    startPoint: .topTrailing,
                    endPoint: .bottomTrailing
                ),
                lineWidth: 1
            )
        )
        .padding(12)
    }
}

#Preview {
    GridComponent(title: "Temperature", value: "12,5", icon: "thermometer.variable", height: 100)
}
