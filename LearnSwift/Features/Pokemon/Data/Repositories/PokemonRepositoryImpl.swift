//
//  PokemonRepositoryImpl.swift
//  LearnSwift
//
//  PokéDirectory - Actor-based Thread Safe Repository Implementation
//

import Foundation

actor PokemonRepositoryImpl: PokemonRepository {
    private let remoteDataSource: PokemonRemoteDataSource
    private let localDataSource: PokemonLocalDataSource
    private var cachedPokemons: [Int: Pokemon] = [:]

    init(
        remoteDataSource: PokemonRemoteDataSource,
        localDataSource: PokemonLocalDataSource
    ) {
        self.remoteDataSource = remoteDataSource
        self.localDataSource = localDataSource
    }

    func fetchPokemonList(limit: Int, offset: Int) async throws -> [Pokemon] {
        let dto = try await remoteDataSource.fetchPokemonList(limit: limit, offset: offset)

        return try await withThrowingTaskGroup(of: Pokemon.self) { group in
            for item in dto.results {
                let components = item.url.trimmingCharacters(in: CharacterSet(charactersIn: "/")).components(separatedBy: "/")
                if let idString = components.last, let id = Int(idString) {
                    group.addTask {
                        try await self.fetchPokemonDetail(id: id)
                    }
                }
            }

            var pokemons: [Pokemon] = []
            for try await pokemon in group {
                pokemons.append(pokemon)
            }
            return pokemons.sorted(by: { $0.id < $1.id })
        }
    }

    func fetchPokemonDetail(id: Int) async throws -> Pokemon {
        let isFavorite = localDataSource.isFavorite(id: id)

        if let cached = cachedPokemons[id] {
            var updated = cached
            updated.isFavorite = isFavorite
            return updated
        }

        let detailDTO = try await remoteDataSource.fetchPokemonDetail(id: id)

        let types = detailDTO.types.map { $0.type.name }
        let stats = detailDTO.stats.map { PokemonStat(name: $0.stat.name, value: $0.baseStat) }

        let spriteURL = URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(id).png")
        let artworkURL = URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/\(id).png")

        let pokemon = Pokemon(
            id: id,
            name: detailDTO.name,
            types: types,
            height: Double(detailDTO.height) / 10.0,
            weight: Double(detailDTO.weight) / 10.0,
            stats: stats,
            spriteURL: spriteURL,
            artworkURL: artworkURL,
            isFavorite: isFavorite
        )

        cachedPokemons[id] = pokemon
        return pokemon
    }

    func toggleFavorite(pokemonId: Int) async throws -> Pokemon {
        let isNowFavorite = localDataSource.toggleFavorite(id: pokemonId)

        if var cached = cachedPokemons[pokemonId] {
            cached.isFavorite = isNowFavorite
            cachedPokemons[pokemonId] = cached
            return cached
        }

        return try await fetchPokemonDetail(id: pokemonId)
    }

    func fetchFavorites() async throws -> [Pokemon] {
        let favoriteIds = Array(localDataSource.getFavoriteIds())

        var results: [Pokemon] = []
        for id in favoriteIds {
            if let p = try? await fetchPokemonDetail(id: id) {
                results.append(p)
            }
        }
        return results.sorted(by: { $0.id < $1.id })
    }
}
