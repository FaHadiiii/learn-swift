//
//  FetchPokemonListUseCase.swift
//  LearnSwift
//
//  PokéDirectory - Fetch Pokemon List & Filter Use Case
//

import Foundation

protocol FetchPokemonListUseCaseProtocol: Sendable {
    func execute(typeFilter: String?, limit: Int) async throws -> [Pokemon]
}

struct FetchPokemonListUseCase: FetchPokemonListUseCaseProtocol {
    private let repository: PokemonRepository

    init(repository: PokemonRepository) {
        self.repository = repository
    }

    func execute(typeFilter: String? = nil, limit: Int = 40) async throws -> [Pokemon] {
        let pokemons = try await repository.fetchPokemonList(limit: limit, offset: 0)

        guard let filter = typeFilter, !filter.isEmpty, filter != "All" else {
            return pokemons
        }

        return pokemons.filter { pokemon in
            pokemon.types.contains { $0.lowercased() == filter.lowercased() }
        }
    }
}
