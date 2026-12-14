//
//  FavoriteRepository.swift
//  Pokedex-iOS
//
//  Created by Xiao Yuan Lv on 12/14/26.
//

import Foundation

protocol FavoriteRepository {
    func toggleFavorite(_ pokemon: Pokemon) throws 
}
