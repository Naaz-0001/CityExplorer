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
}
