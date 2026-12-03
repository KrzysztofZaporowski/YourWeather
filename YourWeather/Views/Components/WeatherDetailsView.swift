//
//  WeatherDetailsView.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 02/12/2026.
//

import SwiftUI

struct WeatherDetailsView: View {
    let maxTemp: String
    let minTemp: String
    let humidity: String
    let pressure: String
    let windSpeed: String
    
    var body: some View {
        Grid(horizontalSpacing: 8, verticalSpacing: 4) {
            GridRow {
                GridComponent(title: "Max Temperature", value: maxTemp, icon: "thermometer.high", height: 100)
                GridComponent(title: "Min Temperature", value: minTemp, icon: "thermometer.low", height: 100)
            }
            GridRow {
                GridComponent(title: "Humidity", value: humidity, icon: "humidity.fill", height: 100)
                GridComponent(title: "Pressure", value: pressure, icon: "water.waves.and.arrow.trianglehead.down", height: 100)
            }
            GridRow {
                GridComponent(title: "Wind speed", value: windSpeed, icon: "wind", height: 100)
                    .gridCellColumns(2)
            }
        }
        .padding(8)
    }
}

#Preview {
    let preview = WeatherModel.mock

    WeatherDetailsView(
        maxTemp: preview.tempMax,
        minTemp: preview.tempMin,
        humidity: preview.humidity,
        pressure: preview.pressure,
        windSpeed: preview.windSpeed
    )
}
