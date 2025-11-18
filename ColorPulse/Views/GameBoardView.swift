import SwiftUI

struct GameBoardView: View {
    @EnvironmentObject private var engine: GameEngine
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 4)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(engine.tiles) { tile in
                TileView(tile: tile)
                    .onTapGesture {
                        engine.handleTileTap(id: tile.id)
                    }
            }
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .strokeBorder(Color.white.opacity(0.15), lineWidth: 1)
        )
        .animation(.spring(response: 0.35, dampingFraction: 0.8), value: engine.tiles)
    }
}

struct TileView: View {
    let tile: Tile

    var body: some View {
        ZStack {
            tile.color
                .opacity(backgroundOpacity)
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .strokeBorder(Color.white.opacity(0.25), lineWidth: 2)
                )
            if tile.isBonus && tile.state == .target {
                Image(systemName: "bolt.fill")
                    .font(.title)
                    .foregroundStyle(.white)
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .overlay(alignment: .bottomTrailing) {
            if tile.state == .revealed {
                Image(systemName: "checkmark.seal.fill")
                    .font(.caption)
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.white, .green)
                    .padding(6)
            }
        }
        .overlay(alignment: .center) {
            if tile.state == .lockedOut {
                Image(systemName: "xmark")
                    .font(.title3)
                    .foregroundStyle(.white)
                    .shadow(radius: 4)
            }
        }
    }

    private var backgroundOpacity: Double {
        switch tile.state {
        case .hidden:
            return 0.4
        case .target:
            return 0.8
        case .revealed:
            return 0.2
        case .lockedOut:
            return 0.1
        }
    }
}

#Preview {
    GameBoardView()
        .environmentObject(GameEngine())
}
