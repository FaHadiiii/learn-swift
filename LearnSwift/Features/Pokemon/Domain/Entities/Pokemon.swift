//
//  Pokemon.swift
//  LearnSwift
//
//  PokéDirectory - Domain Entity
//

import Foundation

struct PokemonStat: Identifiable, Equatable, Sendable {
    var id: String { name }
    let name: String
    let value: Int
}

struct Pokemon: Identifiable, Equatable, Sendable {
    let id: Int
    let name: String
    let types: [String]
    let height: Double // meters
    let weight: Double // kg
    let stats: [PokemonStat]
    let spriteURL: URL?
    let artworkURL: URL?
    var isFavorite: Bool

    var capitalizedName: String {
        name.capitalized
    }

    var formattedId: String {
        String(format: "#%03d", id)
    }

    var primaryType: String {
        types.first?.capitalized ?? "Normal"
    }
}
