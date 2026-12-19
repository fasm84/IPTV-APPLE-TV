import SwiftUI
import AVKit

struct StreamPlayerView: View {
    let streamURL: URL

    @State private var player: AVPlayer?

    var body: some View {
        Group {
            if let player {
                VideoPlayer(player: player)
                    .ignoresSafeArea()
            } else {
                Color.black
                    .ignoresSafeArea()
            }
        }
        .background(Color.black)
        .onAppear {
            let newPlayer = AVPlayer(url: streamURL)
            player = newPlayer
            newPlayer.play()
        }
        .onDisappear {
            player?.pause()
            player = nil
        }
    }
}
