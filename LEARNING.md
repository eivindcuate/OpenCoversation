# What I Learned Building OpenConversation

## Overview

OpenConversation is an accessibility-focused iOS application designed to support written communication and live captions. I am building it with **Swift and SwiftUI** in Xcode.

For **Product 2**, I prioritized two functional features:

1. **Write & Show:** Let users type messages and display them in large, readable text.
2. **Text-to-Speech:** Let users have typed messages spoken aloud.

For **Product 3**, I started building **Live Captions**, a user-controlled speech-to-text mode. My goal is to let someone tap **Start Captions**, read recognized speech, and tap **Stop Captions**. I built the screen and added a speech-recognition service. **On December 17, 2026, live transcription successfully picked up my voice in an iOS 26.1 Simulator.** An earlier test failed in the iOS 27.2 Simulator. Longer conversations and physical-iPhone operation still need testing.

I am learning Swift and SwiftUI while developing these features. I use official documentation as a reference, Stanford CS193p lectures for practical examples, and ChatGPT to help me understand concepts, review code, and debug issues. I distinguish code that I wrote or integrated from features that have actually been tested successfully.

## Resources I Used or Plan to Study

| Resource | Link | What it helped with / what I plan to learn |
|---|---|---|
| The Swift Programming Language — A Swift Tour | https://docs.swift.org/latest/documentation/the-swift-programming-language/guidedtour/ | Swift syntax, variables, constants, functions, closures, and structures |
| Apple — Get Started with SwiftUI | https://developer.apple.com/swiftui/get-started/ | SwiftUI views, layouts, modifiers, navigation, and state |
| Apple — SwiftUI Documentation | https://developer.apple.com/documentation/swiftui | `Text`, `Button`, `VStack`, `HStack`, `TextEditor`, navigation, and state management |
| Stanford CS193p (Spring 2025) | https://cs193p.stanford.edu/ | University lectures about iOS development with SwiftUI |
| Stanford Lecture 1 — Intro to Xcode and SwiftUI | https://www.youtube.com/watch?v=kCjDulwChRQ | Xcode basics and understanding SwiftUI views |
| Stanford Lecture 2 — More SwiftUI Basics | https://cs193p.stanford.edu/ | View modifiers and building interfaces |
| Stanford Lecture 4 — Building CodeBreaker's Model | https://cs193p.stanford.edu/ | State and connecting user interactions to an interface |
| Apple — AVSpeechSynthesizer | https://developer.apple.com/documentation/avfaudio/avspeechsynthesizer | Speaking a typed message aloud |
| Apple — Speech framework | https://developer.apple.com/documentation/speech | Speech recognition and transcription APIs |
| Apple — SFSpeechRecognizer | https://developer.apple.com/documentation/speech/sfspeechrecognizer | Requesting recognition authorization and recognizing speech |
| Apple — Recognizing Speech in Live Audio | https://developer.apple.com/documentation/speech/recognizing-speech-in-live-audio | Reference implementation for capturing audio and displaying recognized text; API/version compatibility must be checked |
| Apple — AVAudioEngine | https://developer.apple.com/documentation/avfaudio/avaudioengine | Capturing and routing microphone audio |

*Resource status: This is a study and reference list. It does not mean I completed every linked tutorial or lecture.*

---

## Learning Log

### Nov 17–29, 2026 — Swift and SwiftUI Fundamentals

**What I didn't know:**

I initially thought `var body: some View` was a function without a return value. I learned that `body` is a computed property whose value conforms to the SwiftUI `View` protocol.

I also learned that Swift supports type inference, so I do not always need to declare a variable's type explicitly.

**How I figured it out:**

I studied Swift concepts and discussed examples with ChatGPT. I used Apple's Swift documentation as a reference and identified Stanford CS193p as a practical learning resource.

Important concepts included:

- `var` and `let` for variables and constants.
- `struct` and `class` and their differences.
- Closures for actions such as a button press.
- `VStack` and `HStack` for arranging views.
- View modifiers such as `.padding()` and `.font()`.
- `var body: some View` as a computed property.
- `@State` and bindings for user-editable messages.

**Where AI got it wrong or needed verification:**

Earlier AI-assisted planning sometimes described SwiftData storage or speech recognition as though they were already implemented. They were only proposed. Reviewing the actual source code helped me distinguish a plan from a completed feature.

I learned that AI-generated code must be understood, compiled, and tested before I can describe it as working.

**What I planned:**

I chose a two-mode home screen:

- **Notebook — Write & Show**
- **Microphone — Live Captions**

I prioritized displaying typed messages in large text and speaking them aloud before attempting live transcription.

### Nov 30, 2026 — Product 2 Prototype

**What I built:**

I implemented and committed the initial SwiftUI prototype. The source code contains:

- A `NavigationStack` home screen with two `NavigationLink` mode cards.
- `WriteShowView` with a `TextEditor` bound to `@State private var message`.
- A **Show Message** button that presents `LargeMessageView` using `.fullScreenCover`.
- A **Speak Message** button using `AVSpeechSynthesizer` and `AVSpeechUtterance`.
- A Live Captions navigation destination that initially displayed **Coming Soon**.

I also recorded a Product 2 demonstration: https://youtu.be/M_YIGcTK8AM

**What I learned:**

`@State` stores data that changes while a SwiftUI view is in use, and a binding such as `$message` lets `TextEditor` read and update that value. `AVSpeechSynthesizer` is **text-to-speech**, which is a different task from **speech-to-text**.

**Limitations:**

The Product 2 code did not include working speech recognition or SwiftData storage. Partner testing and follow-up feedback were not yet documented in the README.

### Dec 15, 2026 — Product 3: Refactoring and Live Captions

**What I wanted to accomplish:**

I wanted to add live speech-to-text without putting all the code inside `ContentView.swift`. I also wanted to understand how SwiftUI communicates with a separate service object.

**What I changed:**

I reorganized my local Swift files into this structure:

```text
OpenConversation/
├── MyApp.swift
├── ContentView.swift
├── WriteShowView.swift
├── LiveCaptionsView.swift
└── Services/
    └── LiveCaptionService.swift
```

- `MyApp.swift` remains the app entry point.
- `ContentView.swift` contains the home screen and `ModeCard`.
- `WriteShowView.swift` contains `WriteShowView`, `LargeMessageView`, and text-to-speech.
- `LiveCaptionsView.swift` displays a transcript area, listening status, error messages, and the Start/Stop button.
- `LiveCaptionService.swift` contains the microphone and speech-recognition logic.

I used `SFSpeechRecognizer`, `SFSpeechAudioBufferRecognitionRequest`, and `AVAudioEngine` in the first version of the service. I configured microphone and speech-recognition usage descriptions in the Xcode app target. The simulator displayed the interface, and the app requested permissions.

**New concepts I learned:**

- **Separation of concerns:** Different files and types can own navigation, UI, and audio processing.
- **`ObservableObject`:** A service object can expose data to a SwiftUI view.
- **`@StateObject`:** A view can own and retain its observable service instance.
- **`@Published`:** When the service changes `transcript` or `isListening`, SwiftUI can update the visible interface.
- **Asynchronous code:** The service uses `async`/`await` for permission requests and receives recognition results through a callback.
- **App permissions:** `NSMicrophoneUsageDescription` and `NSSpeechRecognitionUsageDescription` explain why the app requests access. Configuring descriptions does not automatically grant permission.
- **Deployment target vs. device version:** The minimum deployment target is the oldest supported iOS version; it does not have to equal the iPhone's installed version.
- **Code signing:** Running on a physical iPhone requires an appropriate development team and signing configuration.

**Problems I encountered and how I investigated them:**

1. **`Cannot find 'WriteShowView' / 'LiveCaptionsView' in scope`:** I initially opened a workspace or file context that did not compile the views together. Opening the actual `.xcodeproj` let the app build and launch. This taught me to check the project, scheme, and file inclusion before rewriting code.
2. **Simulator launch failure:** An iPhone simulator initially reported a SpringBoard launch failure. A subsequent simulator run launched OpenConversation successfully.
3. **`Failed to initialize recognizer`:** The Live Captions screen launched, but tapping **Start Captions** did not produce a working transcription. It returned to **Microphone off**, and I saw a recognizer-initialization error.
4. **Simulator audio diagnostics:** The debug console included messages such as `AudioDeviceStop: no device with given ID`. I switched the simulator input to my Blue Yeti microphone, but the same recognition problem remained.
5. **API and performance warnings:** Xcode marked `AVAudioEngine`'s `installTap(onBus:bufferSize:format:block:)` as deprecated in iOS 27 and reported an `AVAudioSession` main-thread hang risk. These are warnings and technical debt to address separately from the recognizer failure.
6. **Physical-device testing:** I considered testing on my iPhone 14, but Xcode needed a development team for signing. I chose to defer physical-device testing rather than continue troubleshooting it now.

**What I learned about debugging:**

A successful build, a launched screen, granted microphone permission, and successful speech transcription are **four separate checkpoints**. A working interface does not prove that the recognition service is working. Changing microphone inputs did not resolve the issue, and the logs do not yet prove whether the underlying cause is the simulator, the speech service, or the app's implementation.

**Status at the end of December 15:**

The Live Captions UI and initial recognition-service code were implemented, but transcription had not succeeded in the iOS 27.2 Simulator. The refactored code and initial service were subsequently committed to GitHub (`bd095e0`). Physical-device testing was deferred. See the December 17 entry for the first successful speech-to-text test.

---

### Dec 17, 2026 — Breakthrough: Live Captions Successfully Transcribes Speech

**What I tried:** After receiving `Failed to initialize recognizer` in the iOS 27.2 Simulator, I ran OpenConversation in an **iOS 26.1 Simulator** instead. I used the existing `LiveCaptionsView` and `LiveCaptionService` implementation rather than replacing the speech framework.

**What worked:** The app picked up my voice really well and **displayed my spoken words as live text**. This is the first successful basic real-time speech-to-text test for the Live Captions feature, not a simulated caption preview.

**What I learned:** The simulator runtime can affect speech-recognition behavior. A service failing to initialize in one runtime does not necessarily mean the entire implementation is wrong. Changing the test environment and comparing results helped diagnose the issue more effectively than repeatedly modifying microphone settings.

**What is still uncertain:** The exact reason iOS 27.2 failed has not been proven. I have not yet verified extended listening sessions, whether the microphone keeps listening until I press Stop, preservation of earlier sentences, offline recognition, transcription accuracy in a noisy environment, or behavior on a physical iPhone.

**Next steps:** Record a short Live Captions demonstration; test Start, Stop, and repeated starts; test longer conversations and transcript continuity; and update documentation to distinguish the successful simulator result from still-unverified features.

---

## Next Development Goals

### MVP 1 — Write & Show

**Concepts:** `@State`, bindings, `TextEditor`, `Button`, `NavigationStack`, `.fullScreenCover`, and view modifiers.

**Completion criteria:** A user can type a message, tap Show Message, and display it in large text.

**Status:** Implemented in source code and included in the Product 2 prototype; re-test after the file refactor when practical.

### MVP 2 — Text-to-Speech

**Concepts:** Functions, closures, `AVSpeechSynthesizer`, and `AVSpeechUtterance`.

**Completion criteria:** A user can type a message and press Speak Message to hear it spoken aloud.

**Status:** Implemented in source code; verify behavior again after the refactor.

### MVP 3 — Live Captions

**Concepts:** `ObservableObject`, `@StateObject`, `@Published`, `async`/`await`, microphone permissions, `SFSpeechRecognizer`, `AVAudioEngine`, and error handling.

**Completion criteria:** A user can tap Start Captions, see recognized words update on-screen, and tap Stop Captions to stop microphone capture. Permission-denial and recognition errors should be explained clearly.

**Status (December 17):** **Basic live transcription succeeded in the iOS 26.1 Simulator** and picked up my voice well. Earlier testing failed in the iOS 27.2 Simulator. Extended sessions and physical-device behavior remain unverified.

**Future improvements:** Preserve earlier caption segments, support longer listening sessions, improve start/stop reliability, investigate modern on-device recognition APIs, and eventually add optional SwiftData conversation history with user-controlled deletion.

---

## How I Used AI

I used ChatGPT as a programming tutor and development assistant to explain Swift syntax, design the file structure, provide draft service code, review my Swift files, and suggest debugging steps for Xcode and the simulator.

I checked AI suggestions against what Xcode actually reported. AI sometimes proposed features or attributed an error to the simulator before it was proven. My responsibility is to understand the code, test it, and report the result accurately rather than treating AI-generated code as automatically correct.

## What I Would Do Differently

I would focus on one verifiable milestone at a time: first a compiling app, then working navigation, then permission handling, then actual speech recognition, and finally caption history and persistence.

My development process is:

**Read documentation → Study an example → Write or review code → Build → Test → Document the result → Commit to GitHub**

After the December 17 milestone, I updated README.md and LEARNING.md to accurately document the working speech-to-text test in the iOS 26.1 Simulator while distinguishing planned features from tested functionality. I still want to record a new demo, verify continuous listening and real-device behavior, and obtain additional partner feedback before treating the feature as broadly validated.
