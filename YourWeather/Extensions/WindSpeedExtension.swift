//
//  WindSpeedExtension.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 03/12/2026.
//

import Foundation


extension WeatherModel {
    var windSpeed: String {
        guard let windSpeed = wind?.speed else {
            return "-"
        }
        
        return "\(windSpeed.formatted(.number.precision(.fractionLength(1))))m/s"
    }
}
