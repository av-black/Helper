//
//  MapViewModel.swift
//  Helper
//
//  Created by Алла on 23.09.2026.
//

import Foundation

final class MapViewModel: MapViewModelProtocol {
    private let locationService: LocationServiceProtocol
    
    init(locationService: LocationServiceProtocol) {
        self.locationService = locationService
    }
    
    func viewDidAppear() {
        locationService.requestLocationAuthorizationIfNeeded()
    }
}
