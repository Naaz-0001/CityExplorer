//
//  ContentView.swift
//  CityExplorerShehnazpreet
//
//  Created by Shehnazpreet Singh on 2026-11-28.
//


import SwiftUI

struct ContentView: View {
    
    @State private var viewModel = CityExplorerViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                Text("Select a City ")
                    .font(.largeTitle)
                    .bold()
                
                Picker("Select City", selection: $viewModel.selectedCity) {
                    ForEach(City.allCities) { city in
                        Text(city.name)
                            .tag(city)
                    }
                }
                .pickerStyle(.menu)
                
                VStack(alignment: .leading, spacing: 12) {
                    
                    Text("Selected City")
                        .font(.headline)
                    
                    Text(viewModel.selectedCity.name)
                        .font(.title2)
                        .bold()
                    
                    Text("Latitude: \(viewModel.selectedCity.latitude)")
                    
                    Text("Longitude: \(viewModel.selectedCity.longitude)")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
                
                Spacer()
            }
            .padding()
            .navigationTitle("City Explorer")
        }
    }
}


#Preview {
    ContentView()
}
