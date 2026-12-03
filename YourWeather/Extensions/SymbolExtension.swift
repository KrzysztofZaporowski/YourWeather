//
//  SymbolExtension.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 02/12/2026.
//

extension WeatherModel {
    var symbol: String {
        guard let icon = weather?.first?.icon else { return "cloud" }
        
        switch icon {
        case "01d":
            return "sun.max.fill"
        case "01n":
            return "moon.stars.fill"
        case "02d", "02n":
            return "cloud.sun.fill"
        case "03d", "03n":
            return "cloud.fill"
        case "09d", "09n", "10d", "10n":
            return "cloud.rain.fill"
        case "11d", "11n":
            return "cloud.bolt.rain.fill"
        case "13d", "13n":
            return "snowflake"
        case "50d", "50n":
            return "cloud.fog.fill"
        default:
            return "cloud"
        }
    }
}
