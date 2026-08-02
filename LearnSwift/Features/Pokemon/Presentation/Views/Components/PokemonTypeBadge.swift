//
//  PokemonTypeBadge.swift
//  LearnSwift
//
//  PokéDirectory - UI Type Chip Component
//

import SwiftUI

struct PokemonTypeBadge: View {
    let typeName: String

    var body: some View {
        Text(typeName.capitalized)
            .font(.caption2)
            .fontWeight(.bold)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(typeColor.opacity(0.2))
            .foregroundColor(typeColor)
            .clipShape(Capsule())
    }

    private var typeColor: Color {
        switch typeName.lowercased() {
        case "fire": return .orange
        case "water": return .blue
        case "grass": return .green
        case "electric": return .yellow
        case "poison": return .purple
        case "flying": return .indigo
        case "bug": return .mint
        case "psychic": return .pink
        default: return .gray
        }
    }
}
