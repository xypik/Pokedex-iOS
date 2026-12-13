//
//  PokedexTabView.swift
//  Pokedex-iOS
//
//  Created by Xiao Yuan Lv on 12/13/26.
//


import SwiftUI

struct PokedexTabView: View {

    @State private var viewModel = PokemonViewModel()

    var body: some View {

        TabView {

            ContentView(viewModel: viewModel)
            .tabItem {
                Label("Pokédex", systemImage: "square.grid.2x2.fill")
            }

            NavigationStack {
                PokemonFavoriteView(viewModel: viewModel)
            }
            .tabItem {
                Label("Favorites", systemImage: "heart.fill")
            }
        }
        .tint(.red)
    }
}

#Preview {
    PokedexTabView()
}
