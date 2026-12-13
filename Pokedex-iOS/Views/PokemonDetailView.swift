//
//  PokemonDetailView.swift
//  Pokedex-iOS
//
//  Created by Xiao Yuan Lv on 12/13/26.
//


import SwiftUI

struct PokemonDetailView: View {

    let pokemon: Pokemon

    @State private var viewModel = PokemonDetailViewModel()

    var body: some View {

        ScrollView {

            if viewModel.isLoading {

                ProgressView("Loading Pokémon details...")
                    .padding(.top, 100)

            } else if let error = viewModel.errorMessage {

                ContentUnavailableView(
                    "Unable to Load",
                    systemImage: "wifi.exclamationmark",
                    description: Text(error)
                )

            } else if let detail = viewModel.detail {

                VStack(spacing: 24) {

                    // MARK: Artwork

                    VStack(spacing: 12) {

                        Text("#\(detail.id)")
                            .font(.headline)
                            .foregroundStyle(.secondary)

                        AsyncImage(url: detail.imageURL) { image in
                            image
                                .resizable()
                                .scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(height: 220)

                        Text(detail.name.capitalized)
                            .font(.largeTitle.bold())

                        // MARK: Types

                        HStack(spacing: 10) {
                            ForEach(detail.types, id: \.type.name) { item in
                                PokemonTypeBadge(type: item.type.name)
                            }
                        }
                    }

                    // MARK: Physical Information

                    HStack(spacing: 16) {

                        infoCard(
                            title: "Height",
                            value: String(
                                format: "%.1f m",
                                Double(detail.height) / 10
                            )
                        )

                        infoCard(
                            title: "Weight",
                            value: String(
                                format: "%.1f kg",
                                Double(detail.weight) / 10
                            )
                        )
                    }

                    // MARK: Abilities

                    VStack(alignment: .leading, spacing: 12) {

                        Text("Abilities")
                            .font(.title2.bold())

                        ForEach(
                            detail.abilities,
                            id: \.ability.name
                        ) { item in

                            Text(item.ability.formattedName)
                                .font(.body)
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }

                    // MARK: Stats

                    VStack(alignment: .leading, spacing: 16) {

                        Text("Base Stats")
                            .font(.title2.bold())

                        ForEach(detail.stats, id: \.stat.name) { stat in

                            PokemonStatRow(
                                name: stat.stat.name,
                                value: stat.baseStat
                            )
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle(pokemon.formattedName)
        .navigationBarTitleDisplayMode(.inline)
        .task(id: pokemon.id) {
            await viewModel.loadDetail(id: pokemon.id)
        }
    }

    // MARK: Reusable Information Card

    private func infoCard(
        title: String,
        value: String
    ) -> some View {

        VStack(spacing: 8) {

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(value)
                .font(.title3.bold())
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    NavigationStack {
        PokemonDetailView(
            pokemon: Pokemon(
                name: "pikachu",
                url: "https://pokeapi.co/api/v2/pokemon/25/"
            )
        )
    }
}
