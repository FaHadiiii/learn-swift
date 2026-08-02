//
//  MainTabView.swift
//  LearnSwift
//
//  PokéDirectory - Main Navigation Container (2 Tabs)
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: Tab = .pokedex

    enum Tab: Hashable {
        case pokedex
        case favorites
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            PokemonListView()
                .tabItem {
                    Label("Pokédex", systemImage: "bolt.circle.fill")
                }
                .tag(Tab.pokedex)

            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "heart.fill")
                }
                .tag(Tab.favorites)
        }
        .tint(.appBrandPrimary)
    }
}

#Preview {
    MainTabView()
}
