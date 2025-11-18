import SwiftUI

enum TileState {
    case hidden
    case target
    case revealed
    case lockedOut
}

struct Tile: Identifiable {
    let id: UUID
    let color: Color
    let isBonus: Bool
    var state: TileState

    init(id: UUID = UUID(), color: Color, state: TileState = .hidden, isBonus: Bool = false) {
        self.id = id
        self.color = color
        self.state = state
        self.isBonus = isBonus
    }
}
