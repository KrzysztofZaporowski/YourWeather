//
//  ContentView.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 01/12/2026.
//

import SwiftUI
import CoreLocationUI

struct ContentView: View {
    @State private var screenState: WeatherScreenState = .empty
    @State var locationManager = LocationManager()
    @State var weatherManager = WeatherManager()
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint:
                    .bottomTrailing)
                        .ignoresSafeArea()
            Group {
                switch screenState {
                case .empty: WelcomeView(onRequestLocation: startLocationFetch)
                case .loading: ProgressView("Fetching weather")
                case .loaded(let weather): WeatherView(weather: weather, onBack: retry)
                case .error(let error): ErrorView(errorMsg: error, onRetry: startLocationFetch)
                }
            }
            .animation(.easeOut, value: screenState.animationKey)
            .task(id: locationManager.locationID) {
                guard let coords = locationManager.location else { return }
                await weatherManager.getWeather(latitude: coords.latitude, longitude: coords.longitude)
                if let weather = weatherManager.decodedWeather {
                    screenState = .loaded(weather)
                } else {
                    screenState = .error(weatherManager.errorMsg ?? "Fetch weather error")
                }
            }
            .onChange(of: locationManager.errorMsg) { _, newError in
                if let newError {
                    screenState = .error(newError)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
    
    private func startLocationFetch() {
        screenState = .loading
        locationManager.requestLocation()
    }
    private func retry() {
        screenState = .empty
    }
}

#Preview {
    ContentView()
}
