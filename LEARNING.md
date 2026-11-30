# What I Learned Building OpenConversation

## Overview

OpenConversation is an accessibility-focused iOS application designed to support written communication and, eventually, live captions.

For Product 2, my development priorities are:

1. **Write & Show:** Allow users to type and display large, readable messages.
2. **Text-to-Speech:** Allow users to have their typed messages spoken aloud.

I am learning Swift and SwiftUI while developing these features. I use official documentation to understand the language and frameworks, Stanford lectures to see practical examples, and ChatGPT to help explain concepts and debug code.

## Resources I Used or Plan to Study

| Resource | Link | What it helped with / what I plan to learn |
|---|---|---|
| The Swift Programming Language — A Swift Tour | https://docs.swift.org/latest/documentation/the-swift-programming-language/guidedtour/ | Swift syntax, variables, constants, functions, closures, and structures |
| Apple — Get Started with SwiftUI | https://developer.apple.com/swiftui/get-started/ | SwiftUI views, layouts, modifiers, navigation, and state |
| Apple — SwiftUI Documentation | https://developer.apple.com/documentation/swiftui | Reference for components such as Text, Button, VStack, HStack, and TextEditor |
| Stanford CS193p (Spring 2025) | https://cs193p.stanford.edu/ | University lectures about developing iOS applications using SwiftUI |
| Stanford Lecture 1 — Intro to Xcode and SwiftUI | https://www.youtube.com/watch?v=kCjDulwChRQ | Xcode basics and understanding SwiftUI views |
| Stanford Lecture 2 — More SwiftUI Basics | https://cs193p.stanford.edu/ | View modifiers and building interfaces |
| Stanford Lecture 4 — Building CodeBreaker's Model | https://cs193p.stanford.edu/ | State and connecting user interactions to the interface |
| Apple — AVSpeechSynthesizer | https://developer.apple.com/documentation/avfaudio/avspeechsynthesizer | Generating spoken audio from typed messages |

*Resource status: This table is my study/reference list, not a claim that I have finished every tutorial or lecture.*

---

## Learning Log

### Nov 17 - Nov 29, 2026 — Swift and SwiftUI Fundamentals

**What I didn't know:**

I initially thought `var body: some View` was a function without a return value. I learned that `body` is actually a computed property that returns a value conforming to the SwiftUI `View` protocol.

I also learned that Swift supports type inference, meaning I do not always have to declare the data type explicitly.

**How I figured it out:**

I studied Swift concepts and discussed examples with ChatGPT. I used Apple's Swift documentation to understand the language and identified Stanford CS193p as a practical course for learning SwiftUI.

Some important concepts I studied include:

- `var` and `let` for variables and constants.
- `struct` and `class` and their differences.
- Closures for defining actions, such as button behavior.
- `VStack` and `HStack` for arranging views.
- View modifiers such as `.padding()` and `.font()`.
- `var body: some View` as a computed property.
- `@State` and bindings as the next concepts needed for editable messages.

**Where AI got it wrong or needed verification:**

Some earlier AI-assisted planning described features such as SwiftData storage and speech recognition even though those features had not been implemented.

Reviewing the GitHub repository showed that the committed `ContentView.swift` still contained the starter screen. I learned to distinguish proposed architecture from completed and tested code.

AI-generated code also needs to be compiled, tested, and understood before I can describe it as working.

**What I built / changed:**

I planned the application's two-mode interface:

- **Notebook — Write & Show**
- **Microphone — Live Captions**

I also identified two first-priority functional capabilities: displaying a typed message in large text and speaking that message using Apple's speech synthesizer.

These capabilities still require successful testing and a GitHub commit before being marked complete.

---

## Next Development Goals

### MVP 1 — Write & Show

**Concepts to practice:** `@State`, `TextEditor`, `Button`, `NavigationStack`, and view modifiers.

**Completion criteria:** A user can type a message, tap Show Message, and display it in large text.

**Status:** Pending verification in Xcode.

### MVP 2 — Text-to-Speech

**Concepts to practice:** Functions, closures, `AVSpeechSynthesizer`, and `AVSpeechUtterance`.

**Completion criteria:** A user can type a message and press Speak Message to hear it spoken aloud on the device.

**Status:** Pending implementation and testing.

---

## How I Used AI

I used ChatGPT as a programming tutor to explain Swift syntax, understand SwiftUI concepts, compare implementation approaches, and prepare sample code.

I am responsible for understanding the code and checking it against official documentation. I will test the functionality in Xcode and record any compiler errors, fixes, and lessons learned.

## What I Would Do Differently

I would focus on completing one small feature at a time instead of attempting to implement every planned feature immediately.

My development process is:

**Read documentation → Study an example → Write code → Test in Xcode → Commit to GitHub**

For future development, I plan to learn Apple's Speech framework for live captions and SwiftData for optional local conversation history. These are not completed Product 2 features.
