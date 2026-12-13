
import Foundation

struct PokemonResponse: Decodable {
    let results: [Pokemon]
    let next: String?
}

struct Pokemon: Decodable, Identifiable {
    let name: String
    let url: String

    var id: Int {
        Int(url.split(separator: "/").last ?? "0") ?? 0
    }

    var imageURL: URL? {
        URL(string:
            "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/\(id).png"
        )
    }

    var formattedName: String {
        name.capitalized
    }
}

// MARK: - Detail Models

struct PokemonDetail: Decodable {
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let types: [PokemonTypeSlot]
    let abilities: [PokemonAbilitySlot]
    let stats: [PokemonStat]

    var imageURL: URL? {
        URL(string:
            "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/\(id).png"
        )
    }
}

struct PokemonTypeSlot: Decodable {
    let type: NamedResource
}

struct PokemonAbilitySlot: Decodable {
    let ability: NamedResource
}

struct PokemonStat: Decodable {
    let baseStat: Int
    let stat: NamedResource

    enum CodingKeys: String, CodingKey {
        case baseStat = "base_stat"
        case stat
    }
}

struct NamedResource: Decodable {
    let name: String

    var formattedName: String {
        name.capitalized
    }
}
