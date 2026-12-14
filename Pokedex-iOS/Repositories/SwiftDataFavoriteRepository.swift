//
//  SwiftDataFavoriteRepository.swift
//  Pokedex-iOS
//
//  Created by Xiao Yuan Lv on 12/14/26.
//


import Foundation
import SwiftData

final class SwiftDataFavoriteRepository: FavoriteRepository {

    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func toggleFavorite(_ pokemon: Pokemon) throws {

        let pokemonID = pokemon.id

        let descriptor = FetchDescriptor<FavoritePokemon>(
            predicate: #Predicate { favorite in
                favorite.id == pokemonID
            }
        )

        let existingFavorite = try modelContext.fetch(
            descriptor
        ).first

        if let existingFavorite {
            modelContext.delete(existingFavorite)
        } else {
            modelContext.insert(
                FavoritePokemon(pokemon: pokemon)
            )
        }

        try modelContext.save()
    }
}
