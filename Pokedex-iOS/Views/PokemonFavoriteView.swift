//
//  PokemonFavoriteView.swift
//  Pokedex-iOS
//
//  Created by Xiao Yuan Lv on 12/13/26.
//


import SwiftUI
import SwiftData

struct PokemonFavoriteView: View {

    @Bindable var viewModel: PokemonViewModel

    @Query(sort: \FavoritePokemon.savedAt, order: .reverse)
    private var favorites: [FavoritePokemon]
    
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {

        ScrollView {

            if favorites.isEmpty {

                ContentUnavailableView(
                    "No Favorites Yet",
                    systemImage: "heart",
                    description: Text(
                        "Save your favorite Pokémon to see them here."
                    )
                )

            } else {
                LazyVGrid(columns: columns, spacing: 16) {

                    ForEach(favorites) { favorite in

                        favoriteCard(for: favorite)
                       
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Favorites")
    }
    
    @ViewBuilder
    private func favoriteCard(
        for favorite: FavoritePokemon
    ) -> some View {
        let pokemon = Pokemon(
            name: favorite.name, url: favorite.url
        )
        
        NavigationLink {
            PokemonDetailView(pokemon: pokemon)
        } label: {
            PokemonCardView(pokemon: pokemon, isFavorite: true, onFavoriteTap: {
                    viewModel.toggleFav(pokemon)
                }
            )
        }.buttonStyle(.plain)
    }
}
