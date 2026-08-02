//
//  PokemonDetailView.swift
//  LearnSwift
//
//  PokéDirectory - Pokemon Detail View
//

import SwiftUI

struct PokemonDetailView: View {
    let pokemon: Pokemon
    let onFavoriteToggle: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header Image Banner
                ZStack(alignment: .topTrailing) {
                    RoundedRectangle(cornerRadius: AppTheme.CornerRadius.large, style: .continuous)
                        .fill(AppTheme.brandHeaderGradient)
                        .frame(height: 240)
                        .overlay(
                            AsyncImage(url: pokemon.artworkURL ?? pokemon.spriteURL) { phase in
                                if let image = phase.image {
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .padding(20)
                                } else {
                                    ProgressView()
                                }
                            }
                        )

                    Button(action: onFavoriteToggle) {
                        Image(systemName: pokemon.isFavorite ? "heart.fill" : "heart")
                            .font(.title2)
                            .foregroundColor(pokemon.isFavorite ? .red : .white)
                            .padding(12)
                            .background(.thinMaterial)
                            .clipShape(Circle())
                    }
                    .padding(16)
                }

                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(pokemon.formattedId)
                                .font(.subheadline)
                                .fontWeight(.bold)
                                .foregroundColor(.secondary)

                            Text(pokemon.capitalizedName)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                        }

                        Spacer()

                        HStack(spacing: 8) {
                            ForEach(pokemon.types, id: \.self) { type in
                                PokemonTypeBadge(typeName: type)
                            }
                        }
                    }

                    // Physical Attributes Card
                    HStack {
                        Spacer()
                        VStack(spacing: 4) {
                            Text(String(format: "%.1f m", pokemon.height))
                                .font(.headline)
                                .fontWeight(.bold)
                            Text("Height")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Divider()
                            .frame(height: 30)
                        Spacer()
                        VStack(spacing: 4) {
                            Text(String(format: "%.1f kg", pokemon.weight))
                                .font(.headline)
                                .fontWeight(.bold)
                            Text("Weight")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                    .padding(16)
                    .background(Color.appCardBackground)
                    .cornerRadius(AppTheme.CornerRadius.medium)

                    // Base Stats
                    Text("Base Stats")
                        .font(.title2)
                        .fontWeight(.bold)

                    VStack(spacing: 12) {
                        ForEach(pokemon.stats) { stat in
                            HStack {
                                Text(stat.name.capitalized.replacingOccurrences(of: "-", with: " "))
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .frame(width: 110, alignment: .leading)

                                Text("\(stat.value)")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                    .frame(width: 40, alignment: .trailing)

                                ProgressView(value: Double(min(stat.value, 150)), total: 150.0)
                                    .tint(.appBrandPrimary)
                            }
                        }
                    }
                    .padding(16)
                    .background(Color.appCardBackground)
                    .cornerRadius(AppTheme.CornerRadius.medium)
                }
            }
            .padding(16)
        }
        .navigationTitle(pokemon.capitalizedName)
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(uiColor: .systemGroupedBackground))
    }
}
