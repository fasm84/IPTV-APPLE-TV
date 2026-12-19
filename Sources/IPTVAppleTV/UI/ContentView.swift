import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("IPTV")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Welcome")
                    .font(.title3)
                    .foregroundStyle(.gray)
            }
        }
    }
}