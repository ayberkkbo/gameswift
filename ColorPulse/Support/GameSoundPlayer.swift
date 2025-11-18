import AVFoundation

final class GameSoundPlayer {
    static let shared = GameSoundPlayer()
    private var players: [String: AVAudioPlayer] = [:]

    func play(named name: String) {
        guard let url = Bundle.main.url(forResource: name, withExtension: "wav") else { return }
        if let player = players[name] {
            player.currentTime = 0
            player.play()
            return
        }

        do {
            let player = try AVAudioPlayer(contentsOf: url)
            player.prepareToPlay()
            player.play()
            players[name] = player
        } catch {
            print("Sound error: \(error.localizedDescription)")
        }
    }
}
