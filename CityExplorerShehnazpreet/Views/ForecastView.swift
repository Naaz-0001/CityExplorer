//
//  ForecastView.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//

import SwiftUI

struct ForecastView: View {
    
    let forecast: [ForecastDay]
    let weatherDescription: (Int) -> String
    
    var body: some View {
        NavigationStack {
            List(forecast) { day in
                
                VStack(alignment: .leading, spacing: 8) {
                    
                    Text(day.date)
                        .font(.headline)
                    
                    Text(weatherDescription(day.weatherCode))
                        .foregroundStyle(.secondary)
                    
                    HStack {
                        Text("Min: \(day.minimumTemperature, specifier: "%.1f")°C")
                        
                        Spacer()
                        
                        Text("Max: \(day.maximumTemperature, specifier: "%.1f")°C")
                    }
                }
                .padding(.vertical, 5)
            }
            .navigationTitle("Five-Day Forecast")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}


#Preview {
    ForecastView(
        forecast: [
            ForecastDay(
                date: "2026-11-29",
                minimumTemperature: 4,
                maximumTemperature: 10,
                weatherCode: 1
            ),
            ForecastDay(
                date: "2026-11-30",
                minimumTemperature: 2,
                maximumTemperature: 8,
                weatherCode: 3
            ),
            ForecastDay(
                date: "2026-12-01",
                minimumTemperature: 5,
                maximumTemperature: 12,
                weatherCode: 61
            ),
            ForecastDay(
                date: "2026-12-02",
                minimumTemperature: 1,
                maximumTemperature: 6,
                weatherCode: 71
            ),
            ForecastDay(
                date: "2026-12-03",
                minimumTemperature: 3,
                maximumTemperature: 9,
                weatherCode: 0
            )
        ],
        weatherDescription: { code in
            switch code {
            case 0: return "Clear Sky"
            case 1, 2, 3: return "Partly Cloudy"
            case 61, 63, 65: return "Rain"
            case 71, 73, 75: return "Snow"
            default: return "Unknown"
            }
        }
    )
}

