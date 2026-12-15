// xcode: set sdk=iOS


import SwiftUI
import AVFoundation


struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("OpenConversation")
                    .font(.largeTitle)
                    .bold()

                Text("Choose how you want to communicate")
                    .multilineTextAlignment(.center)

                
                
                NavigationLink {
                    WriteShowView()
                } label: {
                    ModeCard(
                        icon: "note.text",
                        title: "Write & Show",
                        description: "Type and display messages"
                    )
                }

                NavigationLink {
                    LiveCaptionsView()
                } label: {
                    ModeCard(
                        icon: "mic.fill",
                        title: "Live Captions",
                        description: "Coming Soon"
                    )
                }

                Spacer()
            }
            .padding()
        }
    }
}



struct ModeCard: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(spacing: 20) {
            Image(systemName: icon)
                .font(.largeTitle)
                .frame(width: 50)

            VStack(alignment: .leading) {
                Text(title)
                    .font(.title2)
                    .bold()

                Text(description)
                    .font(.subheadline)
            }

            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .foregroundStyle(.primary)
    }
}



#Preview {
    ContentView()
}

