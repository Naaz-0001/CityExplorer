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
import MapKit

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
                        selectedPlace: $viewModel.selectedPlace,
                        route: viewModel.route
                    )
                    .frame(height: 350)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    if viewModel.isCalculatingRoute {
                        ProgressView("Calculating route...")
                            .padding()
                    }

                    if let route = viewModel.route {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Route Information")
                                .font(.headline)

                            Text("Distance: \(route.distance / 1000, specifier: "%.2f") km")

                            Text("Estimated Time: \(route.expectedTravelTime / 60, specifier: "%.0f") minutes")
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(.gray.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundStyle(.red)
                    }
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
                        Task {
                            await viewModel.calculateDirections(to: place)
                        }
                    }
                }
            }
            .alert(
                "Something went wrong",
                isPresented: Binding(
                    get: { viewModel.errorMessage != nil },
                    set: { if !$0 { viewModel.errorMessage = nil } }
                )
            ) {
                Button("OK", role: .cancel) {
                    viewModel.errorMessage = nil
                }
            } message: {
                Text(viewModel.errorMessage ?? "Please try again.")
            }
        }
    }
}

#Preview {
    ContentView()
}
