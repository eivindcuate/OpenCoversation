
import Foundation
import Combine
import Speech
import AVFoundation

@MainActor
final class LiveCaptionService: ObservableObject {

    // Values observed by LiveCaptionsView
    @Published private(set) var transcript = ""
    @Published private(set) var isListening = false
    @Published private(set) var isStarting = false
    @Published var errorMessage: String?

    // Audio and speech recognition
    private let audioEngine = AVAudioEngine()

    private let recognizer = SFSpeechRecognizer(
        locale: Locale(identifier: "en-US")
    )

    private var recognitionRequest:
        SFSpeechAudioBufferRecognitionRequest?

    private var recognitionTask: SFSpeechRecognitionTask?
    private var hasAudioTap = false

    func start() async {
        guard !isListening && !isStarting else { return }

        isStarting = true
        errorMessage = nil

        // Step 1: Ask for speech recognition permission.
        let speechAllowed = await requestSpeechPermission()

        guard isStarting else { return }

        guard speechAllowed else {
            errorMessage = "Speech recognition permission denied."
            isStarting = false
            return
        }

        // Step 2: Ask for microphone permission.
        let microphoneAllowed =
            await AVAudioApplication.requestRecordPermission()

        guard isStarting else { return }

        guard microphoneAllowed else {
            errorMessage = "Microphone permission denied."
            isStarting = false
            return
        }

        // Step 3: Check recognizer availability.
        guard let recognizer, recognizer.isAvailable else {
            errorMessage = "Speech recognition is unavailable."
            isStarting = false
            return
        }

        do {
            // Step 4: Configure the audio session.
            let session = AVAudioSession.sharedInstance()

            try session.setCategory(
                .record,
                mode: .measurement
            )

            try session.setActive(true)

            // Step 5: Create the recognition request.
            let request = SFSpeechAudioBufferRecognitionRequest()
            request.shouldReportPartialResults = true

            recognitionRequest = request

            // Step 6: Connect microphone audio to the request.
            let inputNode = audioEngine.inputNode
            let format = inputNode.outputFormat(forBus: 0)

            guard format.channelCount > 0 else {
                throw NSError(
                    domain: "OpenConversation",
                    code: 1,
                    userInfo: [
                        NSLocalizedDescriptionKey:
                            "No microphone audio format is available."
                    ]
                )
            }

            inputNode.installTap(
                onBus: 0,
                bufferSize: 1024,
                format: format
            ) { buffer, _ in
                request.append(buffer)
            }

            hasAudioTap = true

            audioEngine.prepare()
            try audioEngine.start()

            transcript = ""
            isListening = true
            isStarting = false

            // Step 7: Receive transcription results.
            recognitionTask = recognizer.recognitionTask(
                with: request
            ) { [weak self] result, error in

                Task { @MainActor [weak self] in
                    guard let self, self.isListening else {
                        return
                    }

                    if let result {
                        self.transcript =
                            result.bestTranscription.formattedString
                    }

                    if let error {
                        self.stop()
                        self.errorMessage = error.localizedDescription

                    } else if result?.isFinal == true {
                        self.stop()
                    }
                }
            }

        } catch {
            stop()
            errorMessage = error.localizedDescription
        }
    }

    func stop() {
        isStarting = false
        isListening = false

        if audioEngine.isRunning {
            audioEngine.stop()
        }

        if hasAudioTap {
            audioEngine.inputNode.removeTap(onBus: 0)
            hasAudioTap = false
        }

        recognitionRequest?.endAudio()
        recognitionTask?.cancel()

        recognitionRequest = nil
        recognitionTask = nil

        try? AVAudioSession.sharedInstance().setActive(
            false,
            options: .notifyOthersOnDeactivation
        )
    }

    private func requestSpeechPermission() async -> Bool {
        await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { status in
                continuation.resume(
                    returning: status == .authorized
                )
            }
        }
    }
}

