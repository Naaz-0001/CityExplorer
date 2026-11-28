//
//  WeatherResponse.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//


import Foundation

struct WeatherResponse: Codable {
    
    let current: CurrentWeather
    let daily: DailyWeather
}

struct CurrentWeather: Codable {
    
    let temperature_2m: Double
    let relative_humidity_2m: Double
    let weather_code: Int
}

struct DailyWeather: Codable {
    
    let time: [String]
    let temperature_2m_max: [Double]
    let temperature_2m_min: [Double]
    let weather_code: [Int]
}

