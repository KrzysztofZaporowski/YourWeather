//
//  PressureExtension.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 03/12/2026.
//
import Foundation

extension WeatherModel {
    var pressure: String {
        guard let pressure = main?.pressure else {
            return "-"
        }
        return "\(pressure.formatted(.number.precision(.fractionLength(1))))kPa"
    }
}
