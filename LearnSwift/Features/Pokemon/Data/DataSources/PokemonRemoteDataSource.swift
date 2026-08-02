//
//  PokemonRemoteDataSource.swift
//  LearnSwift
//
//  PokéDirectory - Remote Data Source consuming PokeAPI via URLSession
//

import Foundation

protocol PokemonRemoteDataSource: Sendable {
    func fetchPokemonList(limit: Int, offset: Int) async throws -> PokemonResponseDTO
    func fetchPokemonDetail(id: Int) async throws -> PokemonDetailDTO
}

final class URLSessionPokemonRemoteDataSource: PokemonRemoteDataSource {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchPokemonList(limit: Int, offset: Int) async throws -> PokemonResponseDTO {
        guard let url = URL(string: "https://pokeapi.co/api/v2/pokemon?limit=\(limit)&offset=\(offset)") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let decoder = JSONDecoder()
        return try decoder.decode(PokemonResponseDTO.self, from: data)
    }

    func fetchPokemonDetail(id: Int) async throws -> PokemonDetailDTO {
        guard let url = URL(string: "https://pokeapi.co/api/v2/pokemon/\(id)") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let decoder = JSONDecoder()
        return try decoder.decode(PokemonDetailDTO.self, from: data)
    }
}
