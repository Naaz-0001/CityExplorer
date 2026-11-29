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
            weather = nil
            forecast = []
            searchText = ""
            errorMessage = nil
            isLoading = false
            isSearching = false
            route = nil
        }
    }
    
    var searchResults: [MKMapItem] = []
    var selectedPlace: MKMapItem?
    var route: MKRoute?
    
    var weather: CurrentWeather?
    var forecast: [ForecastDay] = []
    
    var searchText = ""
    
    var isLoading = false
    var isSearching = false
    var errorMessage: String?
    
    private let weatherService = WeatherService()
    private let mapService = MapService()
    
    var isCalculatingRoute = false
    // WEATHER
    
    func loadWeather() async {
        
        let city = selectedCity
        
        isLoading = true
        errorMessage = nil
        
        defer {
            if selectedCity == city {
                isLoading = false
            }
        }
        
        do {
            let response = try await weatherService.getWeather(
                latitude: city.latitude,
                longitude: city.longitude
            )
            
            guard !Task.isCancelled, selectedCity == city else {
                return
            }
            
            weather = response.current
            
            forecast = response.daily.time.indices.map { index in
                ForecastDay(
                    date: response.daily.time[index],
                    minimumTemperature: response.daily.temperature_2m_min[index],
                    maximumTemperature: response.daily.temperature_2m_max[index],
                    weatherCode: response.daily.weather_code[index]
                )
            }
            
        } catch {
            guard !Task.isCancelled, selectedCity == city else {
                return
            }
            
            errorMessage = "Unable to load weather. Please try again."
        }
    }
    
    // PLACE SEARCH
    
    func searchPlaces() async {
        
        let query = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        
        guard query.count >= 3 else {
            errorMessage = "Please enter at least 3 characters to search."
            return
        }
        
        let city = selectedCity
        
        isSearching = true
        errorMessage = nil
        searchResults = []
        selectedPlace = nil
        route = nil
        
        defer {
            if selectedCity == city {
                isSearching = false
            }
        }
        
        do {
            let results = try await mapService.searchPlaces(
                query: query,
                region: city.region
            )
            
            guard !Task.isCancelled, selectedCity == city else {
                return
            }
            
            searchResults = results
            
            if results.isEmpty {
                errorMessage = "No places found. Try another search."
            }
            
        } catch {
            guard !Task.isCancelled, selectedCity == city else {
                return
            }
            
            errorMessage = "Place search failed. Please try again."
        }
    }
    
    // WEATHER DESCRIPTION
    
    func weatherDescription(code: Int) -> String {
        
        switch code {
        case 0: return "Clear Sky"
        case 1, 2, 3: return "Partly Cloudy"
        case 45, 48: return "Foggy"
        case 51, 53, 55, 56, 57: return "Drizzle"
        case 61, 63, 65, 66, 67: return "Rain"
        case 71, 73, 75, 77: return "Snow"
        case 80, 81, 82: return "Rain Showers"
        case 85, 86: return "Snow Showers"
        case 95, 96, 99: return "Thunderstorm"
        default: return "Unknown"
        }
    }
    
    //Direction
    func calculateDirections(to place: MKMapItem) async {

        guard let destination = place.placemark.location?.coordinate else {
            errorMessage = "Destination coordinates are unavailable."
            return
        }

        let city = selectedCity
        let source = city.coordinate

        isCalculatingRoute = true
        route = nil
        errorMessage = nil

        defer {
            isCalculatingRoute = false
        }

        do {
            let calculatedRoute = try await mapService.getDirections(
                from: source,
                to: destination
            )

            guard !Task.isCancelled,
                  selectedCity == city else {
                return
            }

            route = calculatedRoute

        } catch {
            guard !Task.isCancelled,
                  selectedCity == city else {
                return
            }

            errorMessage = "Unable to calculate directions. Please try another destination."
        }
    }
}
