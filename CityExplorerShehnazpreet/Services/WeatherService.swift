//
//  WeatherService.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//


import Foundation

class WeatherService {
    
    func getWeather(latitude: Double, longitude: Double) async throws -> WeatherResponse {
        
        var components = URLComponents(
            string: "https://api.open-meteo.com/v1/forecast"
        )!
        
        components.queryItems = [
            URLQueryItem(name: "latitude", value: "\(latitude)"),
            URLQueryItem(name: "longitude", value: "\(longitude)"),
            URLQueryItem(
                name: "current",
                value: "temperature_2m,relative_humidity_2m,weather_code"
            ),
            URLQueryItem(
                name: "daily",
                value: "temperature_2m_max,temperature_2m_min,weather_code"
            ),
            URLQueryItem(name: "forecast_days", value: "5"),
            URLQueryItem(name: "timezone", value: "auto")
        ]
        
        guard let url = components.url else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let weather = try JSONDecoder().decode(
            WeatherResponse.self,
            from: data
        )
        
        return weather
    }
}

