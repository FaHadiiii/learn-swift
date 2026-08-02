//
//  PokemonResponseDTO.swift
//  LearnSwift
//
//  PokéDirectory - Codable Data Transfer Objects for PokéAPI
//

import Foundation

struct PokemonResponseDTO: Codable, Sendable {
    let count: Int
    let results: [PokemonResultDTO]
}

struct PokemonResultDTO: Codable, Sendable {
    let name: String
    let url: String
}

struct PokemonDetailDTO: Codable, Sendable {
    let id: Int
    let name: String
    let height: Int // decimeters
    let weight: Int // hectograms
    let types: [PokemonTypeSlotDTO]
    let stats: [PokemonStatSlotDTO]
}

struct PokemonTypeSlotDTO: Codable, Sendable {
    let slot: Int
    let type: PokemonNamedResourceDTO
}

struct PokemonStatSlotDTO: Codable, Sendable {
    let baseStat: Int
    let stat: PokemonNamedResourceDTO

    enum CodingKeys: String, CodingKey {
        case baseStat = "base_stat"
        case stat
    }
}

struct PokemonNamedResourceDTO: Codable, Sendable {
    let name: String
    let url: String
}
