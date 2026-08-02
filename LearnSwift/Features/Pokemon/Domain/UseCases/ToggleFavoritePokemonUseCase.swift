//
//  ToggleFavoritePokemonUseCase.swift
//  LearnSwift
//
//  PokéDirectory - Toggle Favorite Use Case
//

import Foundation

protocol ToggleFavoritePokemonUseCaseProtocol: Sendable {
    func execute(pokemonId: Int) async throws -> Pokemon
}

struct ToggleFavoritePokemonUseCase: ToggleFavoritePokemonUseCaseProtocol {
    private let repository: PokemonRepository

    init(repository: PokemonRepository) {
        self.repository = repository
    }

    func execute(pokemonId: Int) async throws -> Pokemon {
        try await repository.toggleFavorite(pokemonId: pokemonId)
    }
}
