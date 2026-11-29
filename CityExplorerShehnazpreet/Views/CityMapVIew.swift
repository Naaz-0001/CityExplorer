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
    
    @Binding var selectedPlace: MKMapItem?
    
    @State private var cameraPosition: MapCameraPosition
    
    init(
        city: City,
        searchResults: [MKMapItem],
        selectedPlace: Binding<MKMapItem?>
    ) {
        self.city = city
        self.searchResults = searchResults
        self._selectedPlace = selectedPlace
        
        _cameraPosition = State(
            initialValue: .region(city.region)
        )
    }
    
    var body: some View {
        VStack {
            
            Map(
                position: $cameraPosition,
                selection: $selectedPlace
            ) {
                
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
                        .tag(place)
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
    CityMapPreview()
}

struct CityMapPreview: View {

    @State private var selectedPlace: MKMapItem?

    var body: some View {
        CityMapView(
            city: City.allCities[0],
            searchResults: [],
            selectedPlace: $selectedPlace
        )
    }
}
