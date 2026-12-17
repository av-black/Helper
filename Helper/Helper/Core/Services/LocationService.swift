//
//  LocationService.swift
//  Helper
//
//  Created by Alla Mozharova on 07.10.2026.
//

import Foundation
import CoreLocation

final class LocationService: NSObject, LocationServiceProtocol {
    private let locationManager = CLLocationManager()
    
    // MARK: - Init
    
    override init() {
        super.init()
        
        locationManager.delegate = self
    }
    
    // MARK: - Public Methods
    
    func requestLocationAuthorizationIfNeeded() {
        let status = locationManager.authorizationStatus
        
        switch status {
        case .notDetermined:
            locationManager.requestWhenInUseAuthorization()
            
        case .restricted:
            print("Access is restricted")
            
        case .denied:
            print("Access is denied")
            
        case .authorizedWhenInUse, .authorizedAlways:
            print("Access is granted")
            
        @unknown default: break
        }
    }
    
    func isLocationAuthorized() -> Bool {
        let status = locationManager.authorizationStatus
        
        return status == .authorizedWhenInUse || status == .authorizedAlways
    }
}

// MARK: - CLLocationManagerDelegate

extension LocationService: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        print(manager.authorizationStatus)
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations: [CLLocation]) {
        print(didUpdateLocations.last ?? "Location unavailable")
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError: any Error) {
        print(didFailWithError)
    }
}
