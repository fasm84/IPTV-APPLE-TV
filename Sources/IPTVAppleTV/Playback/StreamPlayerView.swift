import SwiftUI
import AVKit

struct StreamPlayerView: View {
    let streamURL: URL

    @State private var player: AVPlayer?
    @State private var isLoading = true
    @State private var errorMessage = ""
    @State private var startupTimeoutTask: Task<Void, Never>?

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            if let player {
                VideoPlayer(player: player)
                    .ignoresSafeArea()
            }

            if isLoading && errorMessage.isEmpty {
                Text("جارٍ تحميل القناة...")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .padding(24)
                    .background(.black.opacity(0.7))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            if !errorMessage.isEmpty {
                VStack(spacing: 16) {
                    Text("تعذّر تشغيل القناة")
                        .font(.title)
                        .bold()

                    Text(errorMessage)
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.85))
                }
                .padding(40)
                .frame(maxWidth: 800)
                .background(.black.opacity(0.85))
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }
        }
        .onAppear {
            startPlayer()
        }
        .onChange(of: player?.currentItem?.status) { _, status in
            if status == .failed {
                startupTimeoutTask?.cancel()
                isLoading = false
                errorMessage = player?.currentItem?.error?.localizedDescription
                    ?? "حدث خطأ أثناء تحميل البث."
            }
        }
        .onChange(of: player?.timeControlStatus) { _, status in
            if status == .playing {
                startupTimeoutTask?.cancel()
                isLoading = false
                errorMessage = ""
            }
        }
        .onDisappear {
            startupTimeoutTask?.cancel()
            player?.pause()
            player = nil
        }
    }

    private func startPlayer() {
        startupTimeoutTask?.cancel()

        isLoading = true
        errorMessage = ""

        let item = AVPlayerItem(url: streamURL)
        let newPlayer = AVPlayer(playerItem: item)

        player = newPlayer
        newPlayer.play()

        startupTimeoutTask = Task {
            do {
                try await Task.sleep(for: .seconds(10))
            } catch {
                return
            }

            guard !Task.isCancelled else { return }

            if newPlayer.timeControlStatus != .playing {
                isLoading = false
                errorMessage = "لم يبدأ البث خلال 10 ثوانٍ. تحقق من رابط القناة واتصال الشبكة."
            }
        }
    }
}
