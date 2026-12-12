//
//  21-SetLocation.swift
//  UIKit + RxSwift version: 21-SetLocation/SetLocation/ViewController.swift
//
//  UIKit drove the label from `geolocationService.location` through a custom
//  Binder that reverse-geocoded each CLLocation. Here the view simply reads
//  the address from an @Observable LocationFetcher.
//

import SwiftUI

struct SetLocationView: View {
    @State private var location = LocationFetcher()

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: "mappin.and.ellipse")
                .font(.system(size: 56))
                .foregroundStyle(.tint)
            Group {
                if location.isLocating {
                    ProgressView()
                } else if let address = location.address {
                    Text(address)
                } else if location.authorizationStatus == .denied {
                    Text("Location access is off. Turn it on in Settings.")
                } else {
                    Text("Location")
                }
            }
            .font(.title3)
            .multilineTextAlignment(.center)
            if let error = location.errorMessage {
                Text(error).font(.footnote).foregroundStyle(.red)
            }
            Spacer()
            Button("Refresh Location") { location.requestLocation() }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
        }
        .padding()
    }
}

#Preview {
    NavigationStack { SetLocationView() }
}
