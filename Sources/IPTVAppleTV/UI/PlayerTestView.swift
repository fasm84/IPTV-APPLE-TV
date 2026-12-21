
import SwiftUI
import AVKit

struct PlayerTestView: View {
    @State private var serverAddress = ""
    @State private var username = ""
    @State private var password = ""
    @State private var streamID = ""

    @State private var streamURL: URL?
    @State private var showPlayer = false
    @State private var errorMessage = ""
    @State private var isOpeningPlayer = false

    var body: some View {
        VStack(spacing: 24) {
            Text("اختبار تشغيل القنوات")
                .font(.largeTitle)
                .bold()

            TextField("Server Address", text: $serverAddress)
            TextField("Username", text: $username)
            SecureField("Password", text: $password)
            TextField("Channel Stream ID", text: $streamID)

            Button {
                startPlayback()
            } label: {
                if isOpeningPlayer {
                    ProgressView()
                } else {
                    Text("تشغيل الاختبار")
                }
            }
            .disabled(isOpeningPlayer)

            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(60)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black)
        .fullScreenCover(isPresented: $showPlayer, onDismiss: {
            isOpeningPlayer = false
        }) {
            if let streamURL {
                StreamPlayerView(streamURL: streamURL)
            }
        }
    }

    private func startPlayback() {
        let server = serverAddress
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .trimmingCharacters(in: CharacterSet(charactersIn: "/"))

        let cleanUsername = username.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanStreamID = streamID.trimmingCharacters(in: .whitespacesAndNewlines)

        guard
            let baseURL = URL(string: server),
            let scheme = baseURL.scheme?.lowercased(),
            ["http", "https"].contains(scheme),
            baseURL.host != nil,
            !cleanUsername.isEmpty,
            !password.isEmpty,
            !cleanStreamID.isEmpty
        else {
            errorMessage = "يرجى التأكد من بيانات الاتصال."
            return
        }

        func encode(_ value: String) -> String {
            let allowed = CharacterSet.alphanumerics
                .union(CharacterSet(charactersIn: "-._~"))
            return value.addingPercentEncoding(withAllowedCharacters: allowed) ?? value
        }

        let address = server
            + "/live/\(encode(cleanUsername))/\(encode(password))/\(encode(cleanStreamID)).ts"

        guard let url = URL(string: address) else {
            errorMessage = "تعذر إنشاء رابط البث."
            return
        }

        errorMessage = ""
        streamURL = url
        isOpeningPlayer = true
        showPlayer = true

        print("IPTV: Player presentation requested.")
    }
}
