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



struct WriteShowView: View {
    @State private var message = ""
    @State private var showFullScreen = false

    // Keep the synthesizer alive between view updates.
    @State private var synthesizer = AVSpeechSynthesizer()

    private var hasMessage: Bool {
        !message.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Type your message")
                .font(.title2)
                .bold()

            TextEditor(text: $message)
                .font(.title3)
                .frame(height: 180)
                .padding(8)
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(.gray.opacity(0.4))
                }

            Button("Show Message") {
                showFullScreen = true
            }
            .buttonStyle(.borderedProminent)
            .disabled(!hasMessage)

            Button("Speak Message") {
                speakMessage()
            }
            .buttonStyle(.bordered)
            .disabled(!hasMessage)

            Spacer()
        }
        .padding()
        .navigationTitle("Write & Show")
        .fullScreenCover(isPresented: $showFullScreen) {
            LargeMessageView(message: message)
        }
    }

    private func speakMessage() {
        synthesizer.stopSpeaking(at: .immediate)

        let utterance = AVSpeechUtterance(string: message)
        utterance.rate = AVSpeechUtteranceDefaultSpeechRate

        synthesizer.speak(utterance)
    }
}



struct LargeMessageView: View {
    let message: String

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack {
            HStack {
                Spacer()

                Button("Close") {
                    dismiss()
                }
            }

            Spacer()

            ScrollView {
                Text(message)
                    .font(.system(size: 42, weight: .semibold))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            }

            Spacer()
        }
        .padding()
    }
}



struct LiveCaptionsView: View {
    var body: some View {
        ContentUnavailableView(
            "Live Captions",
            systemImage: "mic.fill",
            description: Text("Coming in a future version")
        )
        .navigationTitle("Live Captions")
    }
}

#Preview {
    ContentView()
}

