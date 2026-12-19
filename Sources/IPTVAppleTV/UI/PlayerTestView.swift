import SwiftUI

struct PlayerTestView: View {
    @State private var serverAddress = ""
    @State private var username = ""
    @State private var password = ""
    @State private var streamID = ""

    @State private var streamURL: URL?
    @State private var showPlayer = false
    @State private var errorMessage = ""

    var body: some View {
        VStack(spacing: 24) {
            Text("اختبار تشغيل القنوات")
                .font(.largeTitle)
                .bold()

            TextField("Server Address", text: $serverAddress)
            TextField("Username", text: $username)
            SecureField("Password", text: $password)
            TextField("Channel Stream ID", text: $streamID)

            Button("تشغيل الاختبار") {
                startPlayback()
            }

            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundStyle(.red)
            }
        }
        .padding(60)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black)
        .fullScreenCover(isPresented: $showPlayer) {
            if let streamURL {
                StreamPlayerView(streamURL: streamURL)
            }
        }
    }

    private func startPlayback() {
        let server = serverAddress.trimmingCharacters(in: .whitespacesAndNewlines)
            .trimmingCharacters(in: CharacterSet(charactersIn: "/"))

        guard
            let baseURL = URL(string: server),
            let scheme = baseURL.scheme,
            ["http", "https"].contains(scheme.lowercased()),
            !username.isEmpty,
            !password.isEmpty,
            !streamID.isEmpty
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
            + "/live/\(encode(username))/\(encode(password))/\(encode(streamID)).ts"

        guard let url = URL(string: address) else {
            errorMessage = "تعذر إنشاء رابط البث."
            return
        }

        errorMessage = ""
        streamURL = url
        showPlayer = true
    }
}
