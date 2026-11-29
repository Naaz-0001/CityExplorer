//
//  MapService.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//


import Foundation
import MapKit

class MapService {
    
    func searchPlaces(
        query: String,
        region: MKCoordinateRegion
    ) async throws -> [MKMapItem] {
        
        let request = MKLocalSearch.Request()
        
        request.naturalLanguageQuery = query
        request.region = region
        
        let search = MKLocalSearch(request: request)
        
        let response = try await search.start()
        
        return response.mapItems
    }
    
    func getDirections(
        from source: CLLocationCoordinate2D,
        to destination: CLLocationCoordinate2D
    ) async throws -> MKRoute {

        let request = MKDirections.Request()

        request.source = MKMapItem(
            placemark: MKPlacemark(coordinate: source)
        )

        request.destination = MKMapItem(
            placemark: MKPlacemark(coordinate: destination)
        )

        request.transportType = .automobile

        let directions = MKDirections(request: request)
        let response = try await directions.calculate()

        guard let route = response.routes.first else {
            throw MapServiceError.noRoute
        }

        return route
    }

    enum MapServiceError: Error {
        case noRoute
    }
}
