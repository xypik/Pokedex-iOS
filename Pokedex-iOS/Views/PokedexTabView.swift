import SwiftUI
import SwiftData

struct PokedexTabView: View {

    @Environment(\.modelContext) private var modelContext

    @State private var viewModel: PokemonViewModel?
    @State private var selectedTab = 0

    var body: some View {
        Group {
            if let viewModel {
                TabView(selection: $selectedTab) {

                    NavigationStack {
                        ContentView(viewModel: viewModel)
                    }
                    .tabItem {
                        Label(
                            "Pokédex",
                            systemImage: "square.grid.2x2.fill"
                        )
                    }
                    .tag(0)

                    NavigationStack {
                        PokemonFavoriteView(viewModel: viewModel)
                    }
                    .tabItem {
                        Label("Favorites", systemImage: "heart.fill")
                    }
                    .tag(1)
                }
                .tint(.red)

            } else {
                ProgressView()
            }
        }
        .task {
            if viewModel == nil {
                let repository = SwiftDataFavoriteRepository(
                    modelContext: modelContext
                )

                viewModel = PokemonViewModel(
                    favoriteRepository: repository
                )
            }
        }
    }
}
