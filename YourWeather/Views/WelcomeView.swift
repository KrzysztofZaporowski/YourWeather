//
//  WelcomeView.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 02/12/2026.
//

import SwiftUI
import CoreLocationUI

struct WelcomeView: View {
    let onRequestLocation: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "cloud.sun.fill")
                .font(.system(size: 72))
                .symbolRenderingMode(.multicolor)
            VStack(spacing: 8) {
                Text("Welcone in YourWeather")
                    .font(.title.bold())
                Text("Share your location to see the weather")
                    .foregroundStyle(.secondary)
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
            }
            LocationButton(.shareCurrentLocation) {
                onRequestLocation()
            }
            .cornerRadius(16)
        }
        .padding(24)
    }
}

#Preview {
    WelcomeView(onRequestLocation: {})
}
