
import SwiftUI

struct LiveCaptionsView: View {

    @StateObject private var captions = LiveCaptionService()

    var body: some View {
        VStack(spacing: 20) {

            Label(
                captions.isListening ? "Listening..." : "Microphone off",
                systemImage: captions.isListening ? "mic.fill" : "mic.slash"
            )
            .foregroundStyle(
                captions.isListening ? .green : .secondary
            )

            ScrollView {
                Text(
                    captions.transcript.isEmpty
                    ? "Your captions will appear here."
                    : captions.transcript
                )
                .font(.title2)
                .frame(
                    maxWidth: .infinity,
                    alignment: .leading
                )
                .textSelection(.enabled)
            }
            .frame(maxHeight: .infinity)

            if let error = captions.errorMessage {
                Text(error)
                    .foregroundStyle(.red)
                    .font(.footnote)
            }

            Button {
                if captions.isListening {
                    captions.stop()
                } else {
                    Task {
                        await captions.start()
                    }
                }
            } label: {
                Label(
                    captions.isListening
                        ? "Stop Captions"
                        : "Start Captions",
                    systemImage: captions.isListening
                        ? "stop.fill"
                        : "mic.fill"
                )
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .disabled(captions.isStarting)

        }
        .padding()
        .navigationTitle("Live Captions")
        .onDisappear {
            captions.stop()
        }
    }
}



