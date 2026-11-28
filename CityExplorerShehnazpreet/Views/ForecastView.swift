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
    //ForecastView()
}
