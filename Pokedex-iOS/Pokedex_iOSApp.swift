//
//  Pokedex_iOSApp.swift
//  Pokedex-iOS
//
//  Created by Xiao Yuan Lv on 12/13/26.
//

import SwiftUI
import SwiftData

@main
struct Pokedex_iOSApp: App {
    var body: some Scene {
        WindowGroup {
            PokedexTabView()
        }
        .modelContainer(for: FavoritePokemon.self)
    }
}
