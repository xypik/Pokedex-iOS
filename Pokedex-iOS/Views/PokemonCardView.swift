
import SwiftUI

struct PokemonCardView: View {
    let pokemon: Pokemon
    let isFavorite: Bool
    let onFavoriteTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            // Header
            HStack {
                Text("#\(String(format: "%03d", pokemon.id))")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)

                Spacer()

                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                        onFavoriteTap()
                    }
                } label: {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(isFavorite ? .red : .secondary)
                        .frame(width: 36, height: 36)
                        .background(.background.opacity(0.8))
                        .clipShape(Circle())
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(
                    isFavorite ? "Remove from favorites" : "Add to favorites"
                )
            }

            // Pokémon artwork
            AsyncImage(url: pokemon.imageURL) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(maxWidth: .infinity)
            .frame(height: 130)
            .background(Color(.systemBackground).opacity(0.5))
            .clipShape(RoundedRectangle(cornerRadius: 16))

            // Pokémon information
            VStack(alignment: .leading, spacing: 4) {
                Text(pokemon.formattedName)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(1)

//                Text("Pokémon")
//                    .font(.caption)
//                    .foregroundStyle(.secondary)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .strokeBorder(Color.primary.opacity(0.05), lineWidth: 1)
        }
    }
}
