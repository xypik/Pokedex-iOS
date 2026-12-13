//
//  PokemonFavoriteView.swift
//  Pokedex-iOS
//
//  Created by Xiao Yuan Lv on 12/13/26.
//


import SwiftUI

struct PokemonFavoriteView: View {

    @Bindable var viewModel: PokemonViewModel

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {

        Group {

            if viewModel.favoritePokemon.isEmpty {

                ContentUnavailableView(
                    "No Favorites Yet",
                    systemImage: "heart",
                    description: Text(
                        "Save your favorite Pokémon to see them here."
                    )
                )

            } else {

                ScrollView {

                    LazyVGrid(columns: columns, spacing: 16) {

                        ForEach(viewModel.favoritePokemon) { pokemon in

                            NavigationLink {
                                PokemonDetailView(pokemon: pokemon)
                            } label: {
                                PokemonCardView(
                                        pokemon: pokemon,
                                        isFavorite: viewModel.isFavorite(pokemon),
                                        onFavoriteTap: {
                                            viewModel.toggleFavorite(for: pokemon)
                                        }
                                    )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Favorites")
    }
}
