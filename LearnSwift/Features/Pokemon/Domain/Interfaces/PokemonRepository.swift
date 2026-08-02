//
//  PokemonRepository.swift
//  LearnSwift
//
//  PokéDirectory - Domain Repository Protocol
//

import Foundation

protocol PokemonRepository: Sendable {
    func fetchPokemonList(limit: Int, offset: Int) async throws -> [Pokemon]
    func fetchPokemonDetail(id: Int) async throws -> Pokemon
    func toggleFavorite(pokemonId: Int) async throws -> Pokemon
    func fetchFavorites() async throws -> [Pokemon]
}
