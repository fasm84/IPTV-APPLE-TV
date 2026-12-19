import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                VStack(spacing: 30) {
                    Text("IPTV")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("Welcome")
                        .font(.title3)
                        .foregroundStyle(.gray)

                    NavigationLink("اختبار المشغل") {
                        PlayerTestView()
                    }
                    .font(.title2)
                    .padding(.top, 20)
                }
            }
        }
    }
}
