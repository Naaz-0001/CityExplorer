//
//  ExploreTabView.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//


import SwiftUI
import MapKit

struct ExploreTabView: View {

    @Bindable var viewModel: CityExplorerViewModel

    var body: some View {

        ScrollView {

            VStack(spacing: 20) {

                // SELECTED CITY
                Text("Explore \(viewModel.selectedCity.name)")
                    .font(.title2)
                    .bold()

                // PLACE SEARCH
                VStack(alignment: .leading, spacing: 12) {

                    Text("Search Places")
                        .font(.headline)

                    HStack {

                        TextField(
                            "Restaurants, Parks, Museums...",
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

                    if !viewModel.searchResults.isEmpty {
                        Text("\(viewModel.searchResults.count) places found")
                            .font(.subheadline)
                    }
                }

                Divider()

                // MAP
                CityMapView(
                    city: viewModel.selectedCity,
                    searchResults: viewModel.searchResults,
                    selectedPlace: $viewModel.selectedPlace,
                    route: viewModel.route
                )
                .frame(height: 400)
                .clipShape(RoundedRectangle(cornerRadius: 12))

                // ROUTE CALCULATION
                if viewModel.isCalculatingRoute {

                    ProgressView("Calculating route...")
                        .padding()

                }

                // ROUTE INFORMATION
                if let route = viewModel.route {

                    VStack(alignment: .leading, spacing: 10) {

                        Text("Route Information")
                            .font(.headline)

                        Text(
                            "Distance: \(route.distance / 1000, specifier: "%.2f") km"
                        )

                        Text(
                            "Estimated Time: \(route.expectedTravelTime / 60, specifier: "%.0f") minutes"
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(.gray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding()
        }
        .navigationTitle("Explore")

        // PLACE DETAILS SHEET
        .sheet(
            isPresented: Binding(
                get: { viewModel.selectedPlace != nil },
                set: {
                    if !$0 {
                        viewModel.selectedPlace = nil
                    }
                }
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
    }
}
