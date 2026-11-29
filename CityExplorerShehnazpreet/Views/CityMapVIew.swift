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
    let route: MKRoute?
    
    @Binding var selectedPlace: MKMapItem?
    
    @State private var cameraPosition: MapCameraPosition
    
    init(
        city: City,
        searchResults: [MKMapItem],
        selectedPlace: Binding<MKMapItem?>,
        route: MKRoute?
    ) {
        self.city = city
        self.searchResults = searchResults
        self._selectedPlace = selectedPlace
        self.route = route
        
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
                
                if let route = route {
                    MapPolyline(route)
                        .stroke(.blue, lineWidth: 5)
                }
                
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
        .onChange(of: route?.distance) { oldValue, newValue in
            if let route = route {
                cameraPosition = .rect(route.polyline.boundingMapRect)
            }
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
            selectedPlace: $selectedPlace,
            route: nil
        )
    }
}
