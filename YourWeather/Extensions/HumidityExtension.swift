//
//  HumidityExtension.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 03/12/2026.
//

import Foundation

extension WeatherModel {
    var humidity: String {
        guard let humidiy = main?.humidity else {
            return "-"
        }
        return "\(humidiy.formatted(.number.precision(.fractionLength(1))))%"
    }
}
