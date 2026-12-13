//
//  PokemonTypeBadge.swift
//  Pokedex-iOS
//
//  Created by Xiao Yuan Lv on 12/13/26.
//


import SwiftUI

struct PokemonTypeBadge: View {

    let type: String

    var body: some View {

        Text(type.capitalized)
            .font(.caption.bold())
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(
                PokemonTypeColor.color(for: type)
            )
            .clipShape(Capsule())
    }
}
