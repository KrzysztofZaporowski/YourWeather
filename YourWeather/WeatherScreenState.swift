//
//  WeatherScreenState.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 02/12/2026.
//

enum WeatherScreenState {
    case empty
    case loading
    case loaded(WeatherModel)
    case error(String)
    
    var animationKey: Int {
        switch self {
            case .empty: 0
            case .loading: 1
            case .loaded: 2
            case .error: 3
        }
    }
}
