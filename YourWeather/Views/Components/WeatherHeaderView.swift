//
//  WeatherHeaderView.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 02/12/2026.
//

import SwiftUI

struct WeatherHeaderView: View {
    let icon: String
    let description: String
    let temperature: String
    let city: String
    let shape = RoundedRectangle(cornerRadius: 20, style: .continuous)
    
    var body: some View {
        Group {
            HStack{
                VStack{
                    Text(city)
                        .font(.title)
                    Text(temperature)
                        .font(.largeTitle.bold())
                    Text(description)
                }
                .padding(16)
                Spacer()
                Image(systemName: icon)
                    .resizable()
                    .frame(width: 60, height: 60)
                    .padding(16)
            }
        }
        .frame(width: .infinity, height: 220)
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
        .padding()
    }
}

#Preview {
    let weather = WeatherModel.mock

    WeatherHeaderView(
        icon: weather.symbol,
        description: weather.weather?.first?.description ?? "-",
        temperature: weather.temperature,
        city: weather.name ?? "-"
    )
}
