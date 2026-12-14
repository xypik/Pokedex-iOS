
import Foundation
import Observation

@MainActor
@Observable
final class PokemonViewModel {

    private(set) var pokemon: [Pokemon] = []
    private(set) var isLoading = false
    private(set) var isLoadingMore = false
    private(set) var hasMore = true

    var errorMessage: String?
    var searchText = ""
    var selectedType: String?
   

    private(set) var isFiltering = false

    private let service = PokemonService()
    private let pageSize = 20

    private var offset = 0
    private var typePokemonNames: Set<String>?
    
    private let favoriteRepository: FavoriteRepository

    let types = [
        "all", "normal", "fire", "water",
        "electric", "grass", "ice", "fighting",
        "poison", "ground", "flying", "psychic",
        "bug", "rock", "ghost", "dragon",
        "dark", "steel", "fairy"
    ]
    
    init(favoriteRepository: FavoriteRepository) {
        self.favoriteRepository = favoriteRepository
    }

    var filteredPokemon: [Pokemon] {

        pokemon.filter { item in

            let matchesSearch = searchText.isEmpty ||
                item.name.localizedCaseInsensitiveContains(searchText)

            let matchesType = typePokemonNames == nil ||
                typePokemonNames!.contains(item.name)

            return matchesSearch && matchesType
        }
    }

   

    func selectType(_ type: String) async {

        if type == "all" {
            selectedType = nil
            typePokemonNames = nil
            return
        }

        selectedType = type
        isFiltering = true
        typePokemonNames = nil

        defer { isFiltering = false }

        do {
            typePokemonNames = try await service.fetchPokemonNames(
                for: type
            )
        } catch {
            selectedType = nil
            typePokemonNames = nil
            errorMessage = "Unable to load Pokémon type."
        }
    }


    func toggleFav(_ pokemon: Pokemon) {
        do {
            try favoriteRepository.toggleFavorite(pokemon)
        } catch {
            print("Failed to update favorite:", error)
        }
    }

    
    func loadPokemon() async {

        guard pokemon.isEmpty, !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer { isLoading = false }

        await fetchNextPage()
    }

    func loadMorePokemon() async {

        guard !isLoading,
              !isLoadingMore,
              hasMore,
              !pokemon.isEmpty else { return }

        isLoadingMore = true

        defer { isLoadingMore = false }

        await fetchNextPage()
    }

    private func fetchNextPage() async {

        do {
            let response = try await service.fetchPokemon(
                offset: offset,
                limit: pageSize
            )

            pokemon.append(contentsOf: response.results)

            offset += response.results.count
            hasMore = response.next != nil

        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
