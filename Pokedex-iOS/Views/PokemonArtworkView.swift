
import SwiftUI

struct PokemonArtworkView: View {
    let pokemon: Pokemon
    let frameSize: Int

    @State private var retryID = UUID()
    @State private var retryCount = 0

    var body: some View {
        AsyncImage(
            url: pokemon.imageURL,
            transaction: Transaction(animation: .easeInOut)
        ) { phase in

            switch phase {
            case .empty:
                ProgressView()

            case .success(let image):
                image
                    .resizable()
                    .scaledToFit()

            case .failure(let error):
                VStack(spacing: 8) {
                    Image(systemName: "arrow.clockwise.circle")
                        .font(.system(size: 28))

                    Text("Tap to retry")
                        .font(.caption)

                    Text(error.localizedDescription)
                        .font(.system(size: 9))
                        .lineLimit(2)
                }
                .foregroundStyle(.secondary)
                .contentShape(Rectangle())
                .onTapGesture {
                    retryImage()
                }
                .onAppear {
                    print("Image failed:", error)
                }

            @unknown default:
                EmptyView()
            }
        }
        .id(retryID)
        .frame(maxWidth: .infinity)
        .frame(height: CGFloat(frameSize))
    }

    private func retryImage() {
        guard retryCount < 3 else {
            retryCount = 0
            retryID = UUID()
            return
        }

        retryCount += 1
        retryID = UUID()
    }
}
