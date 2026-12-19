import SwiftUI

struct PlayerTestView: View {
    @State private var serverAddress = ""
    @State private var username = ""
    @State private var password = ""
    @State private var streamID = ""

    var body: some View {
        VStack(spacing: 24) {
            Text("اختبار تشغيل القنوات")
                .font(.largeTitle)
                .bold()

            TextField("Server Address", text: $serverAddress)
            TextField("Username", text: $username)
            SecureField("Password", text: $password)
            TextField("Channel Stream ID", text: $streamID)

            Text("سيتم اختبار البث بصيغة TS")
                .foregroundStyle(.secondary)
        }
        .padding(60)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black)
    }
}
