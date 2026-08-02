//
//  FavoritesViewModel.swift
//  LearnSwift
//
//  PokéDirectory - Favorites ViewModel
//

import Foundation
import SwiftUI

@Observable
@MainActor
final class FavoritesViewModel {
    private(set) var state: ViewState<[Pokemon]> = .idle

    private let fetchFavoritePokemonUseCase: FetchFavoritePokemonUseCaseProtocol
    private let toggleFavoritePokemonUseCase: ToggleFavoritePokemonUseCaseProtocol

    init(
        fetchFavoritePokemonUseCase: FetchFavoritePokemonUseCaseProtocol? = nil,
        toggleFavoritePokemonUseCase: ToggleFavoritePokemonUseCaseProtocol? = nil
    ) {
        self.fetchFavoritePokemonUseCase = fetchFavoritePokemonUseCase ?? AppContainer.shared.fetchFavoritePokemonUseCase
        self.toggleFavoritePokemonUseCase = toggleFavoritePokemonUseCase ?? AppContainer.shared.toggleFavoritePokemonUseCase
    }

    func loadFavorites() async {
        state = .loading
        do {
            let favorites = try await fetchFavoritePokemonUseCase.execute()
            state = .loaded(favorites)
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    func toggleFavorite(for pokemon: Pokemon) async {
        guard case .loaded(var currentFavorites) = state else { return }

        currentFavorites.removeAll(where: { $0.id == pokemon.id })
        state = .loaded(currentFavorites)

        do {
            _ = try await toggleFavoritePokemonUseCase.execute(pokemonId: pokemon.id)
        } catch {
            await loadFavorites()
        }
    }
}
