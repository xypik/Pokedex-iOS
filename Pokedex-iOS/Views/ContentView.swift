
import SwiftUI
import SwiftData

struct ContentView: View {

    @Bindable var viewModel: PokemonViewModel
    @Environment(\.modelContext) private var modelContext
    @Query private var savedFavorites : [FavoritePokemon]
    
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {

        NavigationStack {

            VStack(spacing: 0) {

                // MARK: Type Filter

                ScrollView(.horizontal, showsIndicators: false) {

                    HStack(spacing: 10) {

                        ForEach(viewModel.types, id: \.self) { type in

                            Button {
                                Task {
                                    await viewModel.selectType(type)
                                }
                            } label: {

                                Text(type.capitalized)
                                    .font(.subheadline.bold())
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 9)
                                    .background(
                                        (viewModel.selectedType ?? "all") == type
                                        ? Color.blue
                                        : Color(.secondarySystemBackground)
                                    )
                                    .foregroundStyle(
                                        (viewModel.selectedType ?? "all") == type
                                        ? .white
                                        : .primary
                                    )
                                    .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding()
                }

                // MARK: Pokémon Grid

                Group {

                    if viewModel.isLoading &&
                        viewModel.pokemon.isEmpty {

                        ProgressView("Loading Pokémon...")
                           

                    } else if viewModel.isFiltering {

                        ProgressView("Filtering Pokémon...")

                    } else if viewModel.filteredPokemon.isEmpty {

                        ContentUnavailableView.search(
                            text: viewModel.searchText
                        )

                    } else {

                        ScrollView {

                            LazyVGrid(
                                columns: columns,
                                spacing: 16
                            ) {

                                ForEach(viewModel.filteredPokemon) { pokemon in

                                    ZStack(alignment: .topTrailing) {

                                        NavigationLink {
                                            PokemonDetailView(
                                                pokemon: pokemon
                                            )
                                        } label: {
                                            PokemonCardView(
                                                    pokemon: pokemon,
                                                    isFavorite: savedFavorites.contains {
                                                        $0.id == pokemon.id
                                                    },
                                                    onFavoriteTap: {
                                                        viewModel.toggleFav(pokemon)
                                                    }
                                                )
                                        }
                                        .buttonStyle(.plain)

                                        
                                    }
                                    .onAppear {

                                        if pokemon.id ==
                                            viewModel.pokemon.last?.id {

                                            Task {
                                                await viewModel.loadMorePokemon()
                                            }
                                        }
                                    }
                                }
                            }
                            .padding()

                            if viewModel.isLoadingMore {
                                ProgressView("Loading more Pokémon...")
                                    .padding()
                            }
                        }
                    }
                }
            }
            .navigationTitle("Pokédex")
            .searchable(
                text: $viewModel.searchText,
                prompt: "Search Pokémon"
            )
            .toolbar {

                ToolbarItem(placement: .topBarTrailing) {

                    NavigationLink {
                        PokemonFavoriteView(
                            viewModel: viewModel
                        )
                    } label: {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(.red)
                    }
                }
            }
            .task {
                viewModel.configureFav(context: modelContext)
                await viewModel.loadPokemon()
            }
        }
    }
}

