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
    var locationID: UUID?
    var errorMsg: String?
    
    override init() {
        super.init()
        manager.delegate = self
    }
    
    func requestLocation() {
        errorMsg = nil
        manager.requestLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        location = locations.first?.coordinate
        locationID = UUID()
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        print("Error getting location: \(error)")
        errorMsg = error.localizedDescription
    }
}
