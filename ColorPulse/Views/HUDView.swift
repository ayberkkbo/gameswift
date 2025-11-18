import SwiftUI

struct HUDView: View {
    @EnvironmentObject private var engine: GameEngine

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                StatCard(title: "Skor", value: "\(engine.score)", icon: "star.fill", color: .yellow)
                StatCard(title: "Seviye", value: "\(engine.level)", icon: "flag.fill", color: .orange)
            }
            .frame(maxWidth: .infinity)

            HStack {
                ProgressView(value: min(engine.timeRemaining, 45), total: 45)
                    .tint(.mint)
                    .animation(.easeInOut(duration: 0.3), value: engine.timeRemaining)
                Label("\(engine.lives)", systemImage: "heart.fill")
                    .font(.title3)
                    .foregroundStyle(.pink)
            }
            .padding()
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}

private struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Label(title, systemImage: icon)
                .font(.caption)
                .foregroundStyle(color)
            Text(value)
                .font(.title2.bold())
                .foregroundStyle(.white)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    HUDView()
        .environmentObject(GameEngine())
}
