//
//  ForecastDay.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//

import Foundation

struct ForecastDay: Identifiable {
    
    let date: String
    let minimumTemperature: Double
    let maximumTemperature: Double
    let weatherCode: Int
    
    var id: String {
        date
    }
}
