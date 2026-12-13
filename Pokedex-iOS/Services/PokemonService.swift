
import Foundation

struct PokemonService {

    func fetchPokemon(
        offset: Int,
        limit: Int = 20
    ) async throws -> PokemonResponse {

        let url = URL(
            string: "https://pokeapi.co/api/v2/pokemon?limit=\(limit)&offset=\(offset)"
        )!

        let (data, _) = try await URLSession.shared.data(from: url)

        return try JSONDecoder().decode(
            PokemonResponse.self,
            from: data
        )
    }

    func fetchPokemonDetail(
        id: Int
    ) async throws -> PokemonDetail {

        let url = URL(
            string: "https://pokeapi.co/api/v2/pokemon/\(id)"
        )!

        let (data, _) = try await URLSession.shared.data(from: url)

        return try JSONDecoder().decode(
            PokemonDetail.self,
            from: data
        )
    }

    func fetchPokemonNames(
        for type: String
    ) async throws -> Set<String> {

        let url = URL(
            string: "https://pokeapi.co/api/v2/type/\(type.lowercased())"
        )!

        let (data, _) = try await URLSession.shared.data(from: url)

        let response = try JSONDecoder().decode(
            PokemonTypeResponse.self,
            from: data
        )

        return Set(response.pokemon.map { $0.pokemon.name })
    }
}

// MARK: - Type Response Models

struct PokemonTypeResponse: Decodable {
    let pokemon: [PokemonTypeEntry]
}

struct PokemonTypeEntry: Decodable {
    let pokemon: NamedResource
}
