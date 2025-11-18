import Combine
import SwiftUI

enum GameState {
    case countdown(seconds: Int)
    case playing
    case paused
    case gameOver
}

@MainActor
final class GameEngine: ObservableObject {
    @Published private(set) var tiles: [Tile] = []
    @Published private(set) var score: Int = 0
    @Published private(set) var bestCombo: Int = 0
    @Published private(set) var comboCount: Int = 0
    @Published private(set) var lives: Int = 3
    @Published private(set) var timeRemaining: TimeInterval = 30
    @Published private(set) var level: Int = 1
    @Published private(set) var state: GameState = .countdown(seconds: 3)
    @Published private(set) var lastRound: RoundStats?

    private var timerCancellable: AnyCancellable?
    private let tilePairs = [Color.red, .orange, .yellow, .green, .blue, .purple, .pink]
    private let tilesPerRow = 4

    func startGame() {
        score = 0
        comboCount = 0
        bestCombo = 0
        lives = 3
        level = 1
        state = .countdown(seconds: 3)
        beginCountdown()
    }

    private func beginCountdown() {
        timerCancellable?.cancel()
        timerCancellable = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .scan(3) { seconds, _ in seconds - 1 }
            .sink { [weak self] seconds in
                guard let self else { return }
                if seconds <= 0 {
                    self.state = .playing
                    self.timeRemaining = 30
                    self.generateTiles()
                    self.beginTimer()
                    self.timerCancellable?.cancel()
                } else {
                    self.state = .countdown(seconds: seconds)
                }
            }
    }

    private func beginTimer() {
        timerCancellable?.cancel()
        timerCancellable = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                Task { await self?.tick() }
            }
    }

    func pauseGame() {
        guard case .playing = state else { return }
        state = .paused
        timerCancellable?.cancel()
    }

    func resumeGame() {
        guard case .paused = state else { return }
        state = .playing
        beginTimer()
    }

    func endGame() {
        timerCancellable?.cancel()
        state = .gameOver
    }

    func handleTileTap(id: UUID) {
        guard case .playing = state else { return }
        guard let index = tiles.firstIndex(where: { $0.id == id }) else { return }

        var tile = tiles[index]

        guard tile.state != .lockedOut else { return }

        if tile.state == .target {
            tile.state = .revealed
            tiles[index] = tile
            playSound("success")
            let base = 50 + level * 5
            comboCount += 1
            bestCombo = max(bestCombo, comboCount)
            let comboBonus = comboCount * 10
            score += base + comboBonus
            if tile.isBonus {
                score += 100
                timeRemaining = min(timeRemaining + 3, 45)
            }
            checkRoundCompleted()
        } else {
            comboCount = 0
            lives -= 1
            score = max(score - 25, 0)
            tiles[index].state = .lockedOut
            playSound("error")
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
                guard let self, index < self.tiles.count else { return }
                if self.tiles[index].state == .lockedOut {
                    self.tiles[index].state = .hidden
                }
            }
            if lives <= 0 {
                endGame()
            }
        }
    }

    private func checkRoundCompleted() {
        guard tiles.allSatisfy({ $0.state != .target }) else { return }
        comboCount += 1
        bestCombo = max(bestCombo, comboCount)
        score += 150 + level * 15
        playSound("streak")
        level += 1
        timeRemaining = min(timeRemaining + 5, 45)
        generateTiles()
    }

    private func generateTiles() {
        var nextTiles: [Tile] = []
        let gridSize = tilesPerRow * tilesPerRow
        let targets = max(3, min(level + 2, gridSize))
        var colors = tilePairs.shuffled()
        if colors.count < gridSize {
            colors += colors
        }
        let bonusIndex = Int.random(in: 0..<gridSize)

        for index in 0..<gridSize {
            var tile = Tile(color: colors[index % colors.count])
            if index < targets {
                tile.state = .target
            }
            if index == bonusIndex && level > 2 {
                tile.state = .target
                tile = Tile(color: colors[index % colors.count], state: .target, isBonus: true)
            }
            nextTiles.append(tile)
        }

        nextTiles.shuffle()
        tiles = nextTiles
        lastRound = RoundStats(level: level, tilesGenerated: gridSize, targetCount: targets, bonusAppeared: level > 2)
    }

    private func tick() async {
        guard case .playing = state else { return }
        guard timeRemaining > 0 else {
            lives -= 1
            comboCount = 0
            if lives <= 0 {
                endGame()
            } else {
                timeRemaining = 25
                generateTiles()
            }
            return
        }

        timeRemaining -= 1
    }

    private func playSound(_ name: String) {
        GameSoundPlayer.shared.play(named: name)
    }
}
