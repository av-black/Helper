//
//  LocationServiceProtocol.swift
//  Helper
//
//  Created by Alla Mozharova on 07.10.2026.
//

import Foundation

protocol LocationServiceProtocol {
    func requestLocationAuthorizationIfNeeded()
    func isLocationAuthorized() -> Bool
}
