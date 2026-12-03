//
//  WeatherModelTemperature.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 02/12/2026.
//

import Foundation

extension WeatherModel {
    var temperature: String {
        guard let temperature = main?.temp else {
            return "-"
        }
        
        return "\(temperature.formatted(.number.precision(.fractionLength(1))))\u{00B0}C"
    }
    
    var feelsLike: String {
        guard let feelsLike = main?.feelsLike else {
            return "-"
        }
        
        return "\(feelsLike.formatted(.number.precision(.fractionLength(1))))\u{00B0}C"
    }
    
    var tempMin: String {
        guard let tempMin = main?.tempMin else {
            return "-"
        }
        
        return "\(tempMin.formatted(.number.precision(.fractionLength(1))))\u{00B0}C"
    }
    
    var tempMax: String {
        guard let tempMax = main?.tempMax else {
            return "-"
        }
        
        return "\(tempMax.formatted(.number.precision(.fractionLength(1))))\u{00B0}C"
    }
}
