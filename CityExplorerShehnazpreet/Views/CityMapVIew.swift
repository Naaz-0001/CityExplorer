//
//  CityMapVIew.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//


import SwiftUI
import MapKit

struct CityMapView: View {
    
    let city: City
    
    @State private var cameraPosition: MapCameraPosition
    
    init(city: City) {
        self.city = city
        _cameraPosition = State(
            initialValue: .region(city.region)
        )
    }
    
    var body: some View {
        VStack {
            
            Map(position: $cameraPosition) {
                
                Marker(
                    city.name,
                    coordinate: city.coordinate
                )
            }
            .mapControls {
                MapCompass()
                MapScaleView()
                MapPitchToggle()
            }
            
            Button("Reset Map") {
                cameraPosition = .region(city.region)
            }
            .buttonStyle(.borderedProminent)
            .padding()
        }
        .onChange(of: city) { oldCity, newCity in
            cameraPosition = .region(newCity.region)
        }
    }
}

#Preview {
    CityMapView(city: City.allCities[0])
}
