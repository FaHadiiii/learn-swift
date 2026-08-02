//
//  PokemonListView.swift
//  LearnSwift
//
//  PokéDirectory - Pokédex Screen View
//

import SwiftUI

struct PokemonListView: View {
    @State private var viewModel = PokemonListViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Type Filter Chips
                typePicker
                    .padding(.vertical, 8)

                // State Content
                switch viewModel.state {
                case .idle, .loading:
                    VStack(spacing: 12) {
                        ProgressView()
                        Text("Catching Pokémon from PokéAPI...")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                case .loaded:
                    if viewModel.filteredPokemons.isEmpty {
                        ContentUnavailableView(
                            "No Pokémon Found",
                            systemImage: "magnifyingglass",
                            description: Text("Try adjusting your type filter or search query.")
                        )
                    } else {
                        pokemonList
                    }

                case .error(let message):
                    ContentUnavailableView {
                        Label("Failed to Fetch", systemImage: "wifi.slash")
                    } description: {
                        Text(message)
                    } actions: {
                        Button("Retry") {
                            Task {
                                await viewModel.loadPokemon()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
            }
            .navigationTitle("Pokédex")
            .background(Color(uiColor: .systemGroupedBackground))
            .searchable(text: $viewModel.searchQuery, prompt: "Search by name or #ID...")
            .task {
                if viewModel.state == .idle {
                    await viewModel.loadPokemon()
                }
            }
            .refreshable {
                await viewModel.loadPokemon()
            }
        }
    }

    // MARK: - Subviews

    private var typePicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(viewModel.availableTypes, id: \.self) { type in
                    let isSelected = viewModel.selectedType == type
                    Button {
                        Task {
                            await viewModel.selectType(type)
                        }
                    } label: {
                        Text(type)
                            .font(.subheadline)
                            .fontWeight(isSelected ? .bold : .regular)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(isSelected ? Color.appBrandPrimary : Color(uiColor: .tertiarySystemFill))
                            .foregroundColor(isSelected ? .white : .primary)
                            .clipShape(Capsule())
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 8)
        }
    }

    private var pokemonList: some View {
        ScrollView {
            LazyVStack(spacing: 14) {
                ForEach(viewModel.filteredPokemons) { pokemon in
                    NavigationLink(destination: PokemonDetailView(pokemon: pokemon) {
                        Task {
                            await viewModel.toggleFavorite(for: pokemon)
                        }
                    }) {
                        PokemonCardView(pokemon: pokemon) {
                            Task {
                                await viewModel.toggleFavorite(for: pokemon)
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(16)
        }
    }
}

#Preview {
    PokemonListView()
}
