import SwiftUI

struct CountdownOverlay: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 96, weight: .heavy, design: .rounded))
            .foregroundStyle(.white)
            .padding(48)
            .background(.ultraThinMaterial)
            .clipShape(Circle())
            .shadow(radius: 24)
    }
}

struct OverlayMessageView: View {
    let title: String
    let message: String
    let primaryAction: () -> Void
    let primaryLabel: String

    var body: some View {
        VStack(spacing: 16) {
            Text(title)
                .font(.largeTitle.bold())
            Text(message)
                .font(.body)
                .multilineTextAlignment(.center)
            Button(primaryLabel, action: primaryAction)
                .buttonStyle(.borderedProminent)
        }
        .padding(32)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 32))
        .shadow(radius: 20)
    }
}

#Preview("Countdown") {
    CountdownOverlay(text: "3")
}

#Preview("GameOver") {
    OverlayMessageView(title: "Oyun Bitti", message: "Skor: 2500", primaryAction: {}, primaryLabel: "Tekrar")
}
