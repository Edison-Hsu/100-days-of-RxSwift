//
//  LocationFetcher.swift
//  Shared by projects 20 and 21. The UIKit versions wrap CLLocationManager in
//  an Rx delegate proxy (`RxCLLocationManagerDelegateProxy`) and expose
//  `authorized` and `location` as Drivers from a `GeolocationService`. Here one
//  @Observable class is the delegate and the views read its properties.
//

import CoreLocation
import Observation

@MainActor
@Observable
final class LocationFetcher: NSObject, CLLocationManagerDelegate {
    private(set) var authorizationStatus: CLAuthorizationStatus
    private(set) var address: String?
    private(set) var isLocating = false
    private(set) var errorMessage: String?

    @ObservationIgnored private let manager = CLLocationManager()

    override init() {
        authorizationStatus = manager.authorizationStatus
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
    }

    var isAuthorized: Bool {
        authorizationStatus == .authorizedWhenInUse || authorizationStatus == .authorizedAlways
    }

    /// Asks for permission if needed, then for one location fix.
    func requestLocation() {
        errorMessage = nil
        if authorizationStatus == .notDetermined {
            manager.requestWhenInUseAuthorization()
        }
        isLocating = true
        manager.requestLocation()
    }

    private func reverseGeocode(latitude: Double, longitude: Double) async {
        // Both are made here, so nothing shared is sent off the main actor.
        let location = CLLocation(latitude: latitude, longitude: longitude)
        let geocoder = CLGeocoder()
        do {
            let placemarks = try await geocoder.reverseGeocodeLocation(location)
            if let placemark = placemarks.first {
                // The same fields the UIKit `displayLocationInfo(placemark:)` joins.
                address = [placemark.thoroughfare, placemark.locality,
                           placemark.administrativeArea, placemark.country]
                    .compactMap { $0 }
                    .joined(separator: " ")
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        isLocating = false
    }

    // CLLocationManager calls its delegate on the thread it was created on,
    // the main thread here.

    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = manager.authorizationStatus
        MainActor.assumeIsolated {
            authorizationStatus = status
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let coordinate = locations.last?.coordinate else { return }
        let latitude = coordinate.latitude
        let longitude = coordinate.longitude
        MainActor.assumeIsolated {
            Task { await reverseGeocode(latitude: latitude, longitude: longitude) }
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        let message = error.localizedDescription
        MainActor.assumeIsolated {
            errorMessage = message
            isLocating = false
        }
    }
}
