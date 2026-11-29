//
//  ContentView.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//


import SwiftUI
import MapKit

struct ContentView: View {

    @State private var viewModel = CityExplorerViewModel()

    var body: some View {

        NavigationStack {

            TabView {

                WeatherTabView(viewModel: viewModel)
                    .tabItem {
                        Label("Weather", systemImage: "cloud.sun")
                    }

                ExploreTabView(viewModel: viewModel)
                    .tabItem {
                        Label("Explore", systemImage: "map")
                    }
            }
            .task(id: viewModel.selectedCity) {
                await viewModel.loadWeather()
            }
            .alert(
                "Something went wrong",
                isPresented: Binding(
                    get: { viewModel.errorMessage != nil },
                    set: {
                        if !$0 {
                            viewModel.errorMessage = nil
                        }
                    }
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
