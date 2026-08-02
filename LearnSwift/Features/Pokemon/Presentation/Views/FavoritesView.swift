//
//  FavoritesView.swift
//  LearnSwift
//
//  PokéDirectory - Favorites Screen View
//

import SwiftUI

struct FavoritesView: View {
    @State private var viewModel = FavoritesViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                switch viewModel.state {
                case .idle, .loading:
                    ProgressView("Loading favorite Pokémon...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                case .loaded(let pokemons):
                    if pokemons.isEmpty {
                        ContentUnavailableView(
                            "No Favorites Yet",
                            systemImage: "heart.slash",
                            description: Text("Tap the heart icon on any Pokémon to add it to your favorites.")
                        )
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 14) {
                                ForEach(pokemons) { pokemon in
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

                case .error(let message):
                    ContentUnavailableView {
                        Label("Failed to Load", systemImage: "exclamationmark.triangle")
                    } description: {
                        Text(message)
                    } actions: {
                        Button("Retry") {
                            Task {
                                await viewModel.loadFavorites()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
            }
            .navigationTitle("Favorites")
            .background(Color(uiColor: .systemGroupedBackground))
            .task {
                await viewModel.loadFavorites()
            }
        }
    }
}

#Preview {
    FavoritesView()
}
