//
//  CityExplorerViewModel.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//


import Foundation
import MapKit
import Observation

@MainActor
@Observable
class CityExplorerViewModel {
    
    var selectedCity = City.allCities[0] {
        didSet {
            searchResults = []
            selectedPlace = nil
            route = nil
        }
    }
    
    var searchResults: [MKMapItem] = []
    var selectedPlace: MKMapItem?
    var route: MKRoute?
}
