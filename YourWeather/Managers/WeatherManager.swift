//
//  WeatherManager.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 01/12/2026.
//

import Foundation
import Observation
import CoreLocation

@Observable
@MainActor
class WeatherManager {
    var decodedWeather: WeatherModel?
    var errorMsg: String?
    var isLoading: Bool = false
    private let apiKey = Secrets.weatherAPIKey
    
    
    func getWeather(latitude: CLLocationDegrees, longitude: CLLocationDegrees) async {
        do {
            errorMsg = nil
            isLoading = true
            guard let url = URL(string: "https://api.openweathermap.org/data/2.5/weather?lat=\(latitude)&lon=\(longitude)&appid=\(apiKey)&units=metric") else {
                throw URLError(.badURL)
            }
            
            let urlRequest = URLRequest(url: url)
            let (data, response) = try await URLSession.shared.data(for: urlRequest)
            
            guard (response as? HTTPURLResponse)?.statusCode == 200 else {
                throw URLError(.badServerResponse)
            }
            
            decodedWeather = try JSONDecoder().decode(WeatherModel.self, from: data)
            isLoading = false
        } catch {
            isLoading = false
            errorMsg = error.localizedDescription
            print("Fething weather error:", error)
        }
    }
}
