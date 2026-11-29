//
//  PlaceDetailView.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//


import SwiftUI
import MapKit

struct PlaceDetailView: View {
    
    let place: MKMapItem
    let onGetDirections: () -> Void
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                
                Text(place.name ?? "Unknown Place")
                    .font(.title)
                    .bold()
                
                Divider()
                
                VStack(alignment: .leading, spacing: 12) {
                    
                    Text("Address")
                        .font(.headline)
                    
                    Text(place.placemark.title ?? "Address unavailable")
                    
                    Text("Coordinates")
                        .font(.headline)
                    
                    if let coordinate = place.placemark.location?.coordinate {
                        
                        Text("Latitude: \(coordinate.latitude)")
                        
                        Text("Longitude: \(coordinate.longitude)")
                    }
                }
                
                Spacer()
                
                Button("Get Directions") {
                    onGetDirections()
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)
            }
            .padding()
            .navigationTitle("Place Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}
