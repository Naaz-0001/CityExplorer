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
    let searchResults: [MKMapItem]
    
    @State private var cameraPosition: MapCameraPosition
    
    init(city: City, searchResults: [MKMapItem]) {
        self.city = city
        self.searchResults = searchResults
        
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
                
                ForEach(searchResults, id: \.self) { place in
                    
                    if let coordinate = place.placemark.location?.coordinate {
                        Marker(
                            place.name ?? "Unknown Place",
                            coordinate: coordinate
                        )
                    }
                }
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
    CityMapView(
        city: City.allCities[0],
        searchResults: []
    )
}
