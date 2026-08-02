//
//  PokemonLocalDataSource.swift
//  LearnSwift
//
//  PokéDirectory - Local Data Source using UserDefaults for persistent storage
//  Equivalent to SharedPreferences / Hive in Flutter.
//

import Foundation

protocol PokemonLocalDataSource: Sendable {
    func getFavoriteIds() -> Set<Int>
    func saveFavoriteIds(_ ids: Set<Int>)
    func isFavorite(id: Int) -> Bool
    func toggleFavorite(id: Int) -> Bool
}

final class UserDefaultsPokemonLocalDataSource: PokemonLocalDataSource, @unchecked Sendable {
    private let userDefaults: UserDefaults
    private let favoriteKeys = "favorite_pokemon_ids"
    private let lock = NSLock()

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults

        // Seed initial default favorites on first app launch
        if userDefaults.object(forKey: favoriteKeys) == nil {
            let initialFavorites: Set<Int> = [1, 4, 7, 25] 
            saveFavoriteIds(initialFavorites)
        }
    }

    func getFavoriteIds() -> Set<Int> {
        lock.lock()
        defer { lock.unlock() }
        let array = userDefaults.array(forKey: favoriteKeys) as? [Int] ?? []
        return Set(array)
    }

    func saveFavoriteIds(_ ids: Set<Int>) {
        lock.lock()
        defer { lock.unlock() }
        userDefaults.set(Array(ids), forKey: favoriteKeys)
    }

    func isFavorite(id: Int) -> Bool {
        getFavoriteIds().contains(id)
    }

    func toggleFavorite(id: Int) -> Bool {
        var favorites = getFavoriteIds()
        let newState: Bool
        if favorites.contains(id) {
            favorites.remove(id)
            newState = false
        } else {
            favorites.insert(id)
            newState = true
        }
        saveFavoriteIds(favorites)
        return newState
    }
}
