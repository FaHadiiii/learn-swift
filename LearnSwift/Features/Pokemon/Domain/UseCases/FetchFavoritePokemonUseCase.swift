//
//  FetchFavoritePokemonUseCase.swift
//  LearnSwift
//
//  PokéDirectory - Fetch Favorites Use Case
//

import Foundation

protocol FetchFavoritePokemonUseCaseProtocol: Sendable {
    func execute() async throws -> [Pokemon]
}

struct FetchFavoritePokemonUseCase: FetchFavoritePokemonUseCaseProtocol {
    private let repository: PokemonRepository

    init(repository: PokemonRepository) {
        self.repository = repository
    }

    func execute() async throws -> [Pokemon] {
        try await repository.fetchFavorites()
    }
}
