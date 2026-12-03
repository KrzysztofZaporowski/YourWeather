//
//  LocationManager.swift
//  YourWeather
//
//  Created by Krzysztof Zaporowski on 01/12/2026.
//

import Foundation
import CoreLocation

@Observable
class LocationManager: NSObject, CLLocationManagerDelegate {
    @ObservationIgnored
    let manager = CLLocationManager()
    
    var location: CLLocationCoordinate2D?
    var isLoading = false
    var errorMsg: String?
    
    override init() {
        super.init()
        manager.delegate = self
    }
    
    func requestLocation() {
        isLoading = true
        manager.requestLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        location = locations.first?.coordinate
        isLoading = false
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        print("Error getting location: \(error)")
        errorMsg = error.localizedDescription
        isLoading = false
    }
}
