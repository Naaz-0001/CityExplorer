//
//  ContentView.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//




import SwiftUI

struct ContentView: View {
    
    @State private var viewModel = CityExplorerViewModel()
    @State private var showForecast = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    
                    HStack{
                        Text("Select A City")
                        
                        Picker("Select City", selection: $viewModel.selectedCity) {
                            ForEach(City.allCities) { city in
                                Text(city.name).tag(city)
                            }
                        }
                        .pickerStyle(.menu)
                    }
                    .font(.largeTitle)
                    .bold()
                    .padding()
                    
                    VStack(alignment: .leading, spacing: 10) {
                        
                        Text(viewModel.selectedCity.name)
                            .font(.title2)
                            .bold()
                        
                        Text("Latitude: \(viewModel.selectedCity.latitude)")
                        Text("Longitude: \(viewModel.selectedCity.longitude)")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    
                    Divider()
                    
                    if viewModel.isLoading {
                        ProgressView("Loading Weather...")
                    }
                    else if let weather = viewModel.weather {
                        
                        VStack(spacing: 12) {
                            
                            Text("Current Weather")
                                .font(.headline)
                            
                            Text("\(weather.temperature_2m, specifier: "%.1f")°C")
                                .font(.largeTitle)
                                .bold()
                            
                            Text(viewModel.weatherDescription(
                                code: weather.weather_code
                            ))
                            
                            Text("Humidity: \(weather.relative_humidity_2m, specifier: "%.0f")%")
                            
                            Button("View Forecast") {
                                showForecast = true
                            }
                            .buttonStyle(.borderedProminent)
                        }
                    }
                    else if let error = viewModel.errorMessage {
                        
                        Text(error)
                            .foregroundStyle(.red)
                        
                        Button("Retry") {
                            Task {
                                await viewModel.loadWeather()
                            }
                        }
                    }
                    
                    Divider()
                    
                    Text("Explore \(viewModel.selectedCity.name)")
                        .font(.title2)
                        .bold()
                    
                    CityMapView(city: viewModel.selectedCity)
                        .frame(height: 350)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding()
            }
            .navigationTitle("City Explorer")
            .task(id: viewModel.selectedCity) {
                await viewModel.loadWeather()
            }
            .sheet(isPresented: $showForecast) {
                ForecastView(
                    forecast: viewModel.forecast,
                    weatherDescription: viewModel.weatherDescription
                )
            }
        }
    }
}


#Preview {
    ContentView()
}
