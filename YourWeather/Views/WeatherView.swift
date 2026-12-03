//
//  WeatherView.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 02/12/2026.
//

import SwiftUI

struct WeatherView: View {
    let weather: WeatherModel
    let onBack: () -> Void
    
    var body: some View {
        VStack {
            WeatherHeaderView(icon: weather.symbol, description: weather.weather?.first?.main ?? "-", temperature: weather.temperature, city: weather.name ?? "-")
            WeatherDetailsView(maxTemp: weather.tempMax, minTemp: weather.tempMin, humidity: weather.humidity, pressure: weather.pressure, windSpeed: weather.windSpeed)
            Button("Back", action: onBack)
            .buttonStyle(.glass)
        }
    }
}

#Preview {
    WeatherView(weather: WeatherModel.mock, onBack: {})
}
