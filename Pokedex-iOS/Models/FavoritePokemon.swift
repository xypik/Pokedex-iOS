//
//  FavoritePokemon.swift
//  Pokedex-iOS
//
//  Created by Xiao Yuan Lv on 12/14/26.
//

import Foundation
import SwiftData

@Model
final class FavoritePokemon {
    @Attribute(.unique) var id: Int
    
    var name: String
    var url: String
    var savedAt: Date
    
    init(pokemon: Pokemon) {
        self.id = pokemon.id
        self.name = pokemon.name
        self.url = pokemon.url
        self.savedAt = Date()
    }
}
