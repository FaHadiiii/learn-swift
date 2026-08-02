//
//  AppContainer.swift
//  LearnSwift
//
//  PokéDirectory - Dependency Injection Container
//

import Foundation

@MainActor
final class AppContainer {
    static let shared = AppContainer()

    // Data Sources
    let pokemonRemoteDataSource: PokemonRemoteDataSource
    let pokemonLocalDataSource: PokemonLocalDataSource

    // Repositories
    let pokemonRepository: PokemonRepository

    // Use Cases
    let fetchPokemonListUseCase: FetchPokemonListUseCaseProtocol
    let fetchFavoritePokemonUseCase: FetchFavoritePokemonUseCaseProtocol
    let toggleFavoritePokemonUseCase: ToggleFavoritePokemonUseCaseProtocol

    private init() {
        // 1. Data Sources (Remote + Local Persistent Storage)
        let pokeRemoteDS = URLSessionPokemonRemoteDataSource()
        let pokeLocalDS = UserDefaultsPokemonLocalDataSource()

        self.pokemonRemoteDataSource = pokeRemoteDS
        self.pokemonLocalDataSource = pokeLocalDS

        // 2. Repository combining Remote & Local Data Sources
        let pokeRepo = PokemonRepositoryImpl(
            remoteDataSource: pokeRemoteDS,
            localDataSource: pokeLocalDS
        )
        self.pokemonRepository = pokeRepo

        // 3. Domain Use Cases
        self.fetchPokemonListUseCase = FetchPokemonListUseCase(repository: pokeRepo)
        self.fetchFavoritePokemonUseCase = FetchFavoritePokemonUseCase(repository: pokeRepo)
        self.toggleFavoritePokemonUseCase = ToggleFavoritePokemonUseCase(repository: pokeRepo)
    }
}
