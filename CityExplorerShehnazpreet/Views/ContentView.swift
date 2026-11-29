//
//  ContentView.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//

//HStack{
//    Text("Select A City")
//    
//    Picker("Select City", selection: $viewModel.selectedCity) {
//        ForEach(City.allCities) { city in
//            Text(city.name).tag(city)
//        }
//    }
//    .pickerStyle(.menu)
//}
//.font(.largeTitle)
//.bold()
//.padding()


import SwiftUI

struct ContentView: View {
    
    @State private var viewModel = CityExplorerViewModel()
    @State private var showForecast = false
    @State private var showDirectionsMessage = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    
                    // CITY SELECTION
                    
                    Picker("Select City", selection: $viewModel.selectedCity) {
                        ForEach(City.allCities) { city in
                            Text(city.name).tag(city)
                        }
                    }
                    .pickerStyle(.menu)
                    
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
                    
                    // CURRENT WEATHER
                    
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
                    
                    Divider()
                    
                    // PLACE SEARCH
                    
                    Text("Search Places")
                        .font(.title2)
                        .bold()
                    
                    HStack {
                        
                        TextField(
                            "e.g. Restaurants, Parks, Museums",
                            text: $viewModel.searchText
                        )
                        .textFieldStyle(.roundedBorder)
                        
                        Button("Search") {
                            Task {
                                await viewModel.searchPlaces()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(viewModel.isSearching)
                    }
                    
                    if viewModel.isSearching {
                        ProgressView("Searching Places...")
                    }
                    
                    if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundStyle(.red)
                            .font(.subheadline)
                    }
                    
                    if !viewModel.searchResults.isEmpty {
                        Text("\(viewModel.searchResults.count) places found")
                            .font(.headline)
                    }
                    
                    Divider()
                    
                    // CITY MAP
                    
                    Text("Explore \(viewModel.selectedCity.name)")
                        .font(.title2)
                        .bold()
                    
                    CityMapView(
                        city: viewModel.selectedCity,
                        searchResults: viewModel.searchResults,
                        selectedPlace: $viewModel.selectedPlace
                    )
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
            .sheet(
                isPresented: Binding(
                    get: { viewModel.selectedPlace != nil },
                    set: { if !$0 {
                        viewModel.selectedPlace = nil
                    }}
                )
            ) {
                if let place = viewModel.selectedPlace {
                    PlaceDetailView(place: place) {
                        showDirectionsMessage = true
                    }
                }
            }
            .alert("Directions", isPresented: $showDirectionsMessage) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Directions functionality will be implemented in the next stage.")
            }
        }
    }
}

#Preview {
    ContentView()
}
