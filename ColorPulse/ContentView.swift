import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var engine: GameEngine
    @State private var showingPauseSheet = false

    var body: some View {
        ZStack {
            LinearGradient(colors: [.black, .purple.opacity(0.5)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 16) {
                HUDView()
                GameBoardView()
                controlBar
            }
            .padding()

            overlay
        }
        .preferredColorScheme(.dark)
        .sheet(isPresented: $showingPauseSheet) {
            PauseSheet()
        }
        .onAppear {
            engine.startGame()
        }
    }

    private var overlay: some View {
        Group {
            switch engine.state {
            case .countdown(let seconds):
                CountdownOverlay(text: "\(seconds)")
            case .gameOver:
                OverlayMessageView(
                    title: "Oyun Bitti",
                    message: "Skor: \(engine.score)",
                    primaryAction: {
                        engine.startGame()
                    },
                    primaryLabel: "Tekrar Oyna"
                )
            default:
                EmptyView()
            }
        }
    }

    private var controlBar: some View {
        HStack {
            Button(action: togglePause) {
                Label(engineStateIcon, systemImage: engineStateIcon)
                    .font(.title2)
                    .foregroundStyle(.white)
            }

            Spacer()

            Button(action: engine.startGame) {
                Text("Sıfırla")
                    .fontWeight(.semibold)
            }
            .buttonStyle(.borderedProminent)
        }
    }

    private var engineStateIcon: String {
        switch engine.state {
        case .paused:
            return "play.circle"
        default:
            return "pause.circle"
        }
    }

    private func togglePause() {
        switch engine.state {
        case .playing:
            engine.pauseGame()
            showingPauseSheet = true
        case .paused:
            showingPauseSheet = false
            engine.resumeGame()
        default:
            break
        }
    }
}

private struct PauseSheet: View {
    @EnvironmentObject private var engine: GameEngine

    var body: some View {
        VStack(spacing: 16) {
            Text("Duraklatıldı")
                .font(.largeTitle)
            Text("Devam etmek için butona bas.")
                .font(.subheadline)
            Button("Devam Et") {
                engine.resumeGame()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(GameEngine())
    }
}
