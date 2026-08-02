//
//  PokemonListViewModel.swift
//  LearnSwift
//
//  PokéDirectory - Pokédex ViewModel
//

import Foundation
import SwiftUI

@Observable
@MainActor
final class PokemonListViewModel {
    private(set) var state: ViewState<[Pokemon]> = .idle
    private(set) var selectedType: String = "All"
    var searchQuery: String = ""

    let availableTypes = ["All", "Grass", "Fire", "Water", "Electric", "Poison", "Flying", "Bug", "Normal"]

    private let fetchPokemonListUseCase: FetchPokemonListUseCaseProtocol
    private let toggleFavoritePokemonUseCase: ToggleFavoritePokemonUseCaseProtocol

    init(
        fetchPokemonListUseCase: FetchPokemonListUseCaseProtocol? = nil,
        toggleFavoritePokemonUseCase: ToggleFavoritePokemonUseCaseProtocol? = nil
    ) {
        self.fetchPokemonListUseCase = fetchPokemonListUseCase ?? AppContainer.shared.fetchPokemonListUseCase
        self.toggleFavoritePokemonUseCase = toggleFavoritePokemonUseCase ?? AppContainer.shared.toggleFavoritePokemonUseCase
    }

    func loadPokemon() async {
        state = .loading
        do {
            let list = try await fetchPokemonListUseCase.execute(typeFilter: selectedType, limit: 30)
            state = .loaded(list)
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    func selectType(_ type: String) async {
        selectedType = type
        await loadPokemon()
    }

    func toggleFavorite(for pokemon: Pokemon) async {
        guard case .loaded(var currentList) = state else { return }

        if let index = currentList.firstIndex(where: { $0.id == pokemon.id }) {
            currentList[index].isFavorite.toggle()
            state = .loaded(currentList)
        }

        do {
            let updated = try await toggleFavoritePokemonUseCase.execute(pokemonId: pokemon.id)
            if let index = currentList.firstIndex(where: { $0.id == updated.id }) {
                currentList[index] = updated
                state = .loaded(currentList)
            }
        } catch {
            await loadPokemon()
        }
    }

    var filteredPokemons: [Pokemon] {
        guard case .loaded(let pokemons) = state else { return [] }
        if searchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return pokemons
        }
        return pokemons.filter { pokemon in
            pokemon.name.localizedCaseInsensitiveContains(searchQuery) ||
            pokemon.formattedId.localizedCaseInsensitiveContains(searchQuery)
        }
    }
}
