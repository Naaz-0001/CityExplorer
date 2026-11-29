//
//  WeatherTabView.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//


import SwiftUI

struct WeatherTabView: View {

    @Bindable var viewModel: CityExplorerViewModel

    @State private var showForecast = false

    private var cityIntroduction: String {

        switch viewModel.selectedCity.name {

        case "Toronto":
            return "Largest city."

        case "Ottawa":
            return "Capital city."

        case "Montreal":
            return "French-speaking city."

        case "Vancouver":
            return "Coastal city."

        default:
            return "Explore city."
        }
    }
    
    var body: some View {

        ScrollView {

            VStack(spacing: 25) {

                // CITY SELECTION
                VStack(spacing: 10) {

                    Text("Select a City")
                        .font(.title2)
                        .bold()

                    Picker("Select City", selection: $viewModel.selectedCity) {
                        ForEach(City.allCities) { city in
                            Text(city.name).tag(city)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                // CITY INFORMATION
                VStack(alignment: .leading, spacing: 8) {

                    Text(viewModel.selectedCity.name)
                        .font(.title)
                        .bold()

                    Text(cityIntroduction)
                            .font(.headline)
                            //.foregroundStyle(.secondary)
                            //.fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(.gray.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))

                // CURRENT WEATHER
                VStack(spacing: 12) {

                    Text("Current Weather")
                        .font(.title2)
                        .bold()

                    if viewModel.isLoading {

                        ProgressView("Loading Weather...")

                    } else if let weather = viewModel.weather {

                        Text(
                            "\(weather.temperature_2m, specifier: "%.1f")°C"
                        )
                        .font(.system(size: 45, weight: .bold))

                        Text(
                            viewModel.weatherDescription(
                                code: weather.weather_code
                            )
                        )

                        Text(
                            "Humidity: \(weather.relative_humidity_2m, specifier: "%.0f")%"
                        )

                        Button("View 5-Day Forecast") {
                            showForecast = true
                        }
                        .buttonStyle(.borderedProminent)

                    } else {

                        Text("Weather information unavailable.")
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.blue.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding()
        }
        .navigationTitle("Weather")
        .sheet(isPresented: $showForecast) {

            ForecastView(
                forecast: viewModel.forecast,
                weatherDescription: viewModel.weatherDescription
            )
        }
    }
}
