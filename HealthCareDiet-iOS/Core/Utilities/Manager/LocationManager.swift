//
//  LocationManager.swift
//  HealthCareDiet_iOS
//

import CoreLocation
import SwiftUI

public class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    public static let shared = LocationManager()
    public var locationStatus: CLAuthorizationStatus?
    private let locationManager = CLLocationManager()
    public var latitude: Double? = 0.0
    public var longitude: Double? = 0.0
    private var locationUpdateHandler: ((Double?, Double?) -> Void)?

    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = .greatestFiniteMagnitude
        locationManager.requestAlwaysAuthorization()
        locationManager.startUpdatingLocation()
    }

    public func requestLocationUpdate(completion: @escaping (Double?, Double?) -> Void) {
        self.locationUpdateHandler = completion
        locationManager.startUpdatingLocation()
    }

    public func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        locationStatus = manager.authorizationStatus
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            manager.startUpdatingLocation()
        case .denied, .restricted:
            print("Location access denied")
            locationUpdateHandler?(nil, nil)
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        default:
            break
        }
    }

    public func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else {
            locationUpdateHandler?(nil, nil)
            return
        }
        let latitude = location.coordinate.latitude
        let longitude = location.coordinate.longitude
        self.latitude = latitude
        self.longitude = longitude
        locationUpdateHandler?(latitude, longitude)
        locationUpdateHandler = nil
    }

    public func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("\(error.localizedDescription)")
        if locationStatus == .notDetermined {
            return
        }
        locationUpdateHandler?(nil, nil)
        locationUpdateHandler = nil
    }
    
    var locationStatusName: String? {
        let clStatus = locationStatus
        if clStatus == .notDetermined {
            return nil
        }
        
        switch clStatus {
        case .authorizedAlways:
            return "Forever"
        case .authorizedWhenInUse:
            return "Onlytime"
        case .denied, .restricted, .notDetermined:
            return "Reject"
        case .none:
            return  "Unknown"
        @unknown default:
            return "Reject"
        }
    }
}
