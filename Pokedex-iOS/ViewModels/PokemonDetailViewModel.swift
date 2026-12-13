//
//  PokemonDetailViewModel.swift
//  Pokedex-iOS
//
//  Created by Xiao Yuan Lv on 12/13/26.
//


import Foundation
import Observation

@MainActor
@Observable
final class PokemonDetailViewModel {

    private(set) var detail: PokemonDetail?
    private(set) var isLoading = false

    var errorMessage: String?

    private let service = PokemonService()

    func loadDetail(id: Int) async {

        guard detail == nil, !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            detail = try await service.fetchPokemonDetail(id: id)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
