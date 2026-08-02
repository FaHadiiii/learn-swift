//
//  PokemonCardView.swift
//  LearnSwift
//
//  PokéDirectory - Pokemon Card Component View
//

import SwiftUI

struct PokemonCardView: View {
    let pokemon: Pokemon
    let onFavoriteTap: () -> Void

    var body: some View {
        HStack(spacing: 16) {
            // Artwork Image
            AsyncImage(url: pokemon.artworkURL ?? pokemon.spriteURL) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(width: 75, height: 75)

                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 75, height: 75)

                case .failure:
                    Image(systemName: "questionmark.square")
                        .font(.largeTitle)
                        .foregroundColor(.secondary)
                        .frame(width: 75, height: 75)

                @unknown default:
                    EmptyView()
                }
            }
            .padding(6)
            .background(Color.appBrandPrimary.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 14))

            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(pokemon.formattedId)
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.secondary)

                    Spacer()

                    Button(action: onFavoriteTap) {
                        Image(systemName: pokemon.isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(pokemon.isFavorite ? .red : .gray)
                            .font(.title3)
                    }
                    .buttonStyle(.plain)
                }

                Text(pokemon.capitalizedName)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)

                HStack(spacing: 6) {
                    ForEach(pokemon.types, id: \.self) { type in
                        PokemonTypeBadge(typeName: type)
                    }
                }
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: AppTheme.CornerRadius.medium, style: .continuous)
                .fill(Color.appCardBackground)
                .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
        )
    }
}
