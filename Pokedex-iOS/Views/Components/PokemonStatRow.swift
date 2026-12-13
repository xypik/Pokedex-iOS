
import SwiftUI

struct PokemonStatRow: View {

    let name: String
    let value: Int

    var body: some View {

        VStack(alignment: .leading, spacing: 7) {

            HStack {

                Text(name.capitalized)
                    .font(.subheadline)

                Spacer()

                Text("\(value)")
                    .font(.subheadline.bold())
                    .monospacedDigit()
            }

            ProgressView(
                value: Double(value),
                total: 255
            )
            .tint(.blue)
        }
    }
}
