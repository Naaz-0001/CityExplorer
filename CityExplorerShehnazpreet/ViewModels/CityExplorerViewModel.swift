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
            errorMessage = nil
        }
    }
    
    var searchResults: [MKMapItem] = []
    var selectedPlace: MKMapItem?
    var route: MKRoute?
    
    var weather: CurrentWeather?
    var forecast: [ForecastDay] = []
    
    var isLoading = false
    var errorMessage: String?
    
    private let weatherService = WeatherService()
    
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
            
            // Prevent old city data from appearing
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
    
    func weatherDescription(code: Int) -> String {
        
        switch code {
        case 0:
            return "Clear Sky"
        case 1, 2, 3:
            return "Partly Cloudy"
        case 45, 48:
            return "Foggy"
        case 51, 53, 55, 56, 57:
            return "Drizzle"
        case 61, 63, 65, 66, 67:
            return "Rain"
        case 71, 73, 75, 77:
            return "Snow"
        case 80, 81, 82:
            return "Rain Showers"
        case 85, 86:
            return "Snow Showers"
        case 95, 96, 99:
            return "Thunderstorm"
        default:
            return "Unknown"
        }
    }
}

