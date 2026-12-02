//
//  ContentView.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 01/12/2026.
//

import SwiftUI
import CoreLocationUI

struct ContentView: View {
    @State var locationManager = LocationManager()
    @State var weatherManager = WeatherManager()
    var body: some View {
        VStack {
            Text("Location")
            LocationButton(.currentLocation) {
                locationManager.requestLocation()
            }
            if let location = locationManager.location {
                Text("Latitude: \(location.latitude)")
                Text("Longitude: \(location.longitude)")
                
                if let main = weatherManager.decodedWeather?.main {
                    if let temp = main.temp {
                        Text("Temperature: \(temp.formatted(.number.precision(.fractionLength(1))))\u{00B0}C")
                    }
                    if let feels_like = main.feelsLike {
                        Text("Feels like: \(feels_like.formatted(.number.precision(.fractionLength(1))))\u{00B0}C")
                    }
                }
            }
        }
        .task(id: locationManager.location?.latitude) {
            if let location = locationManager.location {
                try? await weatherManager.getWeather(
                    latitude: location.latitude,
                    longitude: location.longitude
                )
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
