 import SwiftUI
import AVFoundation

struct WriteShowView: View {
    @State private var message = ""
    @State private var showFullScreen = false

   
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

