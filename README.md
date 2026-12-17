# OpenConversation (Working Title)

> An accessibility-focused mobile communication companion offering two user-selected experiences: **Notebook / Write & Show** for written communication and **Microphone / Live Captions** for reading speech.

**Partner:** Participant A (anonymous Deaf community member) · **Partner's role:** Primary user / discovery partner  
**Developer:** Eivind Cuate-Orea · **Course:** CMP 464/343 Product 2 / Product 3 continuation · **Last updated:** December 17, 2026  
**Live demo:** See Demo section (not yet deployed)

> **Status:** A SwiftUI prototype is implemented with Write & Show, text-to-speech, and an initial Live Captions feature. **On December 17, 2026, Live Captions successfully recognized and displayed my spoken words in an iOS 26.1 Simulator.** An earlier iOS 27.2 Simulator test failed to initialize speech recognition. This is a successful initial speech-to-text test, not yet verification of long conversations or physical-device reliability. Participant A also tried the prototype and gave feedback during a December 5 video call.

---

## 1. About the Partner

Participant A is a Deaf individual who interacts with hearing people in everyday settings such as stores, workplaces, restaurants, school, and family situations. He prefers communicating by exchanging written messages using the Notes app on his phone, rather than relying on lip-reading. He also uses alternative tools when needed.

His goal is to communicate comfortably and complete everyday interactions, including requests such as collecting a package. He reports that some hearing individuals are unfamiliar with written communication accommodations or are unwilling to participate. When an establishment shows little willingness to accommodate his preferred method, he may leave and go elsewhere.

Unlike a business partner, Participant A is an individual end user. **Confirm with the instructor that an individual accessibility partner qualifies for Product 2**, if this has not already been approved. Other Deaf and hard-of-hearing participants may have different needs. The two-option home screen (**Notebook** and **Microphone**) began as my own design proposal, **not** a request from the first interview. Participant A later tried the prototype and liked having communication options during our December 5 video call.

---

## 2. Discovery Log

### Conversation #1 · 9/11/26 · Discovery Reflection · with Primary Deaf Participant

- **Their goals:** Communicate comfortably and independently with hearing people; use written communication rather than lip-reading; complete ordinary interactions without needing to persuade others to use an accessible communication method.
- **How the work happens today:** When communicating with a hearing person, Participant A indicates that he is Deaf, sometimes by pointing toward his ear. He opens Notes, types what he needs, shows the message, and may exchange written messages back and forth. During a package pickup, he types that he is Deaf and is there to collect a package. He has a separate voice-output app when spoken output is useful. He uses Ava to read transcribed speech and ZVRS for telephone communication.
- **Pain points (how often · what it costs):** He reports communication difficulties **daily**. Some hearing individuals ask whether he can lip-read or are unwilling to engage in written communication. This causes frustration, stress, and discomfort. When an establishment is unwilling to accommodate him, he may leave and try another establishment. **Number of such visits, minutes lost, and financial impact have not been measured.** He also reports problems using ZVRS under certain mobile-data/Wi-Fi conditions; the exact technical cause is unverified.
- **Tools they use now:** Phone Notes app (preferred); separate voice-output app; Ava; ZVRS for calls.
- **What they've tried / wish existed:** Uses Notes because it is familiar, easy for him, and works offline. Switches to other tools when needed, but reports connectivity or access difficulties with some alternatives. **He has not yet explicitly requested a new application or approved the proposed feature list.**
- **Best quote:** [Insert a verified verbatim quote, with permission. Current notes are mostly paraphrases, not a reliable transcript.]

**Follow-up questions:** How often does he leave an establishment? Which steps of Notes communication are inconvenient? Would a single communication interface improve his experience, or would he rather keep using Notes? What specifically went wrong when using ZVRS over Wi-Fi?

### Conversation #2 · December 5, 2026 · Video-call feedback · with Primary Deaf Participant

- **Format:** Video call. Participant A tried the OpenConversation prototype.
- **What worked:** He found the app simple and straightforward to use, appreciated its communication options, and said he preferred the experience to his Notes app because of the additional features.
- **What he wanted next:** Improve the visual appearance of the UI and give it more personality while keeping it easy to use.
- **Confidence:** He said the app helped him feel more confident about communicating.
- **Evidence:** His recollected statement is documented in Section 10. Exact wording and permission to publish it still need confirmation.
- **Timeline:** This conversation happened **after the November 30 Product 2 deadline**, so it is documented as later feedback rather than evidence completed before that deadline.

### Additional self-discovery reflection · with Hard-of-Hearing Researcher (not the Product 2 partner)

- **Their goals:** Follow multi-speaker conversations, especially while doing other tasks; identify speakers in captions; recover information missed while concentrating.
- **How the work happens today:** Sometimes uses Apple Live Listen and live transcription. Live Listen's microphone position can affect clarity, and amplification sometimes produces an uncomfortable ringing or echo-like effect. Live transcription helps but, in the researcher's experience, captions are not labeled by speaker.
- **Pain points (how often · what it costs):** Difficulty distinguishing soft speech from louder competing voices and following conversations while coding. During a hackathon, the researcher could not understand a soft-spoken teammate, nodded rather than ask for repetition, and never learned what was said. No captioning tool was active then because using a phone while coding felt inconvenient. Exact frequency, time cost, and project consequences have not been measured.
- **Tools they use now:** Apple Live Listen, Apple's live transcription features, Bluetooth headphones.
- **What they've tried / wish existed:** Speaker labels such as Person 1/Person 2; captions on a nearby phone **or** computer depending on the situation (not simultaneous displays); manual Start Captions; occasional glances with the ability to scroll back; access to past captions until the end of the day, followed by automatic deletion. Manual early deletion remains undecided.
- **Best quote:** “I never found out what they said.” [Researcher's own account; use only if appropriate for the submission.]

**Research distinction:** This self-reflection informs the proposed Microphone / Live Captions mode but does **not** substitute for validating the primary Deaf partner's problem or preferences. The two-button home screen began as a design decision rather than a request from the initial interview. Participant A subsequently liked the communication choices when trying the prototype on December 5; the self-reflection alone does not establish his needs.

---

## 3. Workflow Map (today)

The workflow below reconstructs Participant A's in-person communication process from the package-pickup example and his account of leaving establishments that do not accommodate him. **Review the precise sequence with him before calling this an observed workflow.**

```mermaid
flowchart TD
    A["Needs assistance at an establishment"] --> B["Indicates he is Deaf"]
    B --> C["Opens Notes and shows a written request"]
    C --> D{"Hearing person participates in written communication?"}
    D -->|Yes| E["Exchange messages back and forth 🔁"]
    E --> F["Continue the service interaction"]
    D -->|No| G["Communication breaks down 🕳️"]
    G --> H["May leave for another establishment 🔴"]
    C -.-> I["Optional voice-output backup when useful"]
```

**Legend:** 🔴 added effort / detour · 🔁 repeated message exchange · 🕳️ interaction may remain unresolved. No measured duration is available.

---

## 4. Problem Statement

> **When** Participant A needs assistance from hearing people during everyday interactions at establishments,  
> **he struggles to** establish effective two-way communication when the other person is unfamiliar with or unwilling to use his preferred written method,  
> **which costs him** frustration, stress, additional effort, and sometimes the need to leave for another establishment. He reports encountering communication difficulties **daily**, but the minutes lost and number of unsuccessful visits have **not been measured**.  
> **This happens because** some hearing individuals lack experience communicating with Deaf people or are unwilling to adapt how they communicate.  
> **Right now he** types and exchanges messages on his phone and uses alternative communication methods when needed, **but** these approaches cannot ensure that another person will participate, and some alternatives have presented connectivity difficulties.

**They'll know this is solved when:** [Proposed criterion to validate with Participant A] He can complete more ordinary interactions through his preferred communication method without having to leave because communication could not be established.

**Evidence gaps:** Ask Participant A how often he leaves, what time or effort is involved, and whether easier written/voice communication would actually change the outcome. The proposed product cannot guarantee another person's willingness to cooperate.

---

## 5. Existing vs Desired Solutions

| Area | Today (existing) | Desired / proposed | Gap |
|---|---|---|---|
| Written communication | Participant A prefers offline Notes and exchanges messages with hearing people. | **Implemented:** a dedicated Write & Show mode with a large-message display. | In the December 5 prototype call, he said he preferred this experience to Notes; this has not yet been measured in real-world interactions, and some people may still refuse to participate. |
| Spoken response | A separate voice-output app serves as a backup. | **Implemented:** a Speak Message button in Write & Show using Apple text-to-speech. | Whether this saves time compared with his existing voice-output app has not been measured. |
| Understanding spoken replies | Participant A sometimes uses Ava to read transcribed speech. | **Implemented, initially tested:** a separate Start/Stop Live Captions mode that recognized my voice in an iOS 26.1 Simulator. | Reliability, offline recognition, and benefits for Participant A during actual conversations still need testing. |
| Connectivity | Notes works offline; Participant A reports connectivity issues with some other tools. | **Confirmed preference:** essential written communication should work offline. | Offline live speech recognition is not guaranteed; test the actual phones and recognition engines. |
| Group conversations | Separate self-discovery found captions without speaker labels confusing. | **Researcher preference:** speaker-labeled captions, eventually on a phone or computer. | This is **not** a confirmed requirement from Participant A and is not part of the initial MVP. |
| Mode selection | Notes and other tools are separate experiences today. | **Implemented:** a home screen with two large **icon + title + description** choices and navigation to each mode. | Participant A liked the options during the December 5 feedback call; broader usability remains untested. |

**Solution type:** **Native iOS app using Swift and SwiftUI.** Two user-controlled modes may make different communication methods easy to access without categorizing people as "Deaf mode" or "Hard-of-Hearing mode." Participant A responded positively to the prototype, but real-world usefulness still needs testing. Technology cannot make an unwilling person cooperate.

---

## 6. Features & Benefits

**Current opening experience:** On launch, two large cards let the user select **Write & Show** or **Live Captions**. Both are available to any user, with no diagnosis- or identity-based mode selection. The existing Live Captions card still displays "Coming Soon" even though the feature now has a working basic simulator test; this label should be updated in a later UI change. Participant A tried the prototype and appreciated having options. His feedback suggests improving the app's visual personality while preserving readable text and simple navigation.

| Feature (what it does) | Benefit for the partner / users | MVP or Later? |
|---|---|---|
| Home screen with two labeled icon buttons (Notebook / Microphone) | Simple choice of communication method without forcing a default | **MVP implemented**; partner liked the options |
| **Write & Show mode:** typed message and large readable display | Preserves the writing approach Participant A already prefers | **MVP implemented**; partner preferred the prototype to Notes in initial feedback |
| **Write & Show mode:** tap Speak to read typed text aloud | Optional spoken output without opening a separate app | **MVP implemented** using `AVSpeechSynthesizer` |
| **Live Captions mode:** tap Start / Stop, display recognized words | Lets a user read a hearing person's speech when transcription is desired | **Basic live transcription verified December 17, 2026, in iOS 26.1 Simulator**; longer-session and device testing still needed |
| Scroll back through earlier captions | Helps recover speech missed while working | **Later / caption-mode improvement**; expressed in self-discovery |
| Temporarily retain captions until end of day and automatically delete them | Lets captions be reviewed later while limiting retention | **Later**, based on self-discovery; privacy and consent review needed |
| Speaker labels (Person 1, Person 2) | May help follow group conversations | **Later**, advanced diarization; accuracy not promised |
| Computer caption viewing | Lets a user choose the best screen for a task | **Later**, no simultaneous cross-device sync required by current self-discovery |
| AI-generated replies and camera-based sign-language interpretation | Possible optional communication tools | **Future research**, not validated for partner |

**MVP (2–3 feature priorities, subject to partner confirmation):**
1. **Mode-selection home screen:** a notebook icon / Write & Show card and a microphone icon / Live Captions card, with descriptive labels.
2. **Working offline Write & Show mode**, including optional text-to-speech if the partner finds it useful.
3. **Live Captions mode:** The initial user-started speech-to-text experience now recognizes voice in the iOS 26.1 Simulator. Next, verify longer conversations, Start/Stop behavior, and preservation of earlier captions.

**Later:** Scrollback and retention in live captions; end-of-day expiration; speaker diarization; improved offline transcription; a web/computer caption viewer; optional user-approved quick replies.

**Not doing (Product 2):** Guaranteed offline speech recognition; automatic sign-language interpretation; reliable identification of all overlapping speakers; always-on microphone recording; permanent cloud transcript storage; unsolicited AI replies; forcing cooperation from unwilling people; user classification by Deaf versus hard-of-hearing labels.

**Acceptance questions to test:** Participant A reported preferring the prototype to Notes during the December 5 video call. Can he complete a real interaction with it? Can new participants recognize both mode buttons without instructions? Can Live Captions run through a longer exchange, stop, and restart without losing important text?

---

## 7. Tech Stack & Architecture

OpenConversation is a native iPhone app written in **Swift** using **SwiftUI**. The Product 2 demo focuses on **Write & Show**, while Product 3 adds an initial **Live Captions** screen and speech-recognition service.

| Part | Choice | Why it fits |
|---|---|---|
| Interface | **SwiftUI** | Builds the mode selector, editable message screen, full-screen readable display, and Live Captions view. **Implemented.** |
| Text-to-speech | **AVFoundation / `AVSpeechSynthesizer`** | Reads typed messages aloud from Write & Show. **Implemented.** |
| Audio capture | **AVFoundation / `AVAudioEngine`** | Captures microphone audio for speech recognition. **Implemented.** |
| Speech-to-text | **Apple's Speech framework (`SFSpeechRecognizer`)** | Turns microphone audio into text. **Basic transcription confirmed in iOS 26.1 Simulator.** |
| View state | **`ObservableObject`, `@StateObject`, `@Published`** | Connects the speech service to the caption UI. **Implemented.** |
| Local storage | **SwiftData (planned)** | Intended for future saved conversations and optional expiration; **not implemented** in the current app. |
| Back end | **No custom server** | The current prototype does not have its own backend or cloud transcript database. Apple's recognition service may have its own network requirements. |
| Build and demo | **Xcode and iOS Simulator** | The app was tested in an iOS 26.1 Simulator. Physical-device behavior remains unverified. |

### Architecture

```mermaid
flowchart TD
    A["MyApp.swift"] --> B["ContentView.swift: choose mode"]
    B --> C["WriteShowView.swift"]
    B --> D["LiveCaptionsView.swift"]
    C --> E["LargeMessageView: display typed message"]
    C --> F["AVSpeechSynthesizer: speak message"]
    D --> G["LiveCaptionService.swift"]
    G --> H["AVAudioEngine: capture microphone audio"]
    H --> I["SFSpeechRecognizer: recognize speech"]
    I --> J["Published transcript shown in LiveCaptionsView"]
```

### Live Captions test — December 17, 2026

I initially received a **`Failed to initialize recognizer`** error in the **iOS 27.2 Simulator**. After testing the same Live Captions implementation in an **iOS 26.1 Simulator**, it successfully picked up my spoken voice and displayed the recognized words on-screen. The transcription worked well during this initial test.

This is an important **working speech-to-text milestone**, but it does not yet prove that captions will continue uninterrupted through long conversations, work reliably on physical iPhones, or function offline. The current recognition service can stop when it receives a final recognition result, and it does not preserve a full conversation history. Those are my next improvements.

**Not yet built:** SwiftData saved conversations, conversation expiration/deletion, speaker identification, and captions on a computer.

---

## 8. Solution Brief (for your partner)

**The problem we heard:** You prefer writing messages to communicate with hearing people. Some people do not know how to communicate with you this way, and some do not want to participate. When that happens, you may feel uncomfortable and choose another establishment.

**What we're building:** OpenConversation is a working SwiftUI prototype with **two clear options**: a **notebook for Write & Show** and a **microphone for Live Captions**. Write & Show lets you type, display, and optionally speak a message aloud. Live Captions has now successfully displayed recognized speech during an iOS 26.1 Simulator test, although longer-term reliability is still being tested.

**How it will help:** Our aim is to make written communication easy to access and offer a speech-to-text option without forcing you to change your preferred method. In the December 5 video call, you said you preferred the prototype to Notes and liked its communication options. We still need real-world testing to measure whether it saves time or reduces communication difficulties.

**What you'll need to do:** Choose a mode and type or read messages. In Live Captions, tap Start Captions to begin recognition and Stop Captions to end it. You can share feedback on what feels comfortable or confusing; the other person's willingness to communicate still matters.

**What it won't do (yet):** It will not translate sign language through the camera, guarantee accurate captions in noisy rooms, always work without internet for speech transcription, or make an unwilling person cooperate. Written messages are intended to work offline.

**Partner feedback:** Participant A tried the prototype on December 5, 2026, liked its simplicity and multiple communication options, and suggested a more distinctive visual design. This is early positive feedback, not approval of every planned feature or proof of Live Captions reliability.

---

## 9. Demo
### OpenConversation — Product 2 Demonstration

**Status:** Product 2 prototype demonstration available; app not publicly deployed.

**[Watch the Product 2 Demo on YouTube](https://youtu.be/M_YIGcTK8AM)**

This video demonstrates the current progress of OpenConversation, an iOS accessibility application designed to support communication between Deaf, hard-of-hearing, and hearing individuals.

The application is designed around two communication modes:

- **Write & Show:** A text-based communication experience where users can type and display messages.
- **Live Captions:** A planned speech-to-text mode for reading spoken conversations.

This video documents the **earlier Product 2 prototype**, before the successful Live Captions test. It should not be described as proof that the newer speech-to-text implementation worked at the time the video was made.

### Product 3 — Live Captions milestone (December 17, 2026)

**[Watch the Live Captions Demonstration on YouTube Shorts](https://youtube.com/shorts/7Rx-vMXSflU?feature=share)**

**Tested:** Live speech-to-text recognized my voice and displayed captions successfully in an **iOS 26.1 Simulator**. The earlier **iOS 27.2 Simulator** produced a recognizer-initialization error.

**Demo evidence:** I uploaded a short video of the working Live Captions feature. This documents my initial successful simulator test; it does not yet establish reliability during long conversations or on a physical iPhone.

**Technology:** Swift, SwiftUI, and Xcode.


---

## 10. Partner Feedback

**Date and format:** December 5, 2026 — Video call with Participant A (Deaf community member), after the November 30 Product 2 deadline.

During the video call, I had my partner try the OpenConversation prototype and asked for his feedback on its usability, features, and overall experience compared with his current Notes app.

**Partner statement:**

> "I loved it, this is really helpful and I like how it simple to use and I feel more confident in communicating with this app. I also would like you to improve the UI a bit and make it have personality, but overall I loved it."

*This statement is based on my recollection of the conversation. Exact wording and permission to publish should be confirmed.*


**What worked:**

- My partner found OpenConversation simple, straightforward, and easy to use.
- He liked having multiple communication options instead of relying only on his Notes app.
- He felt that OpenConversation offered a better experience than Notes because of its additional communication features.
- He expressed that the application could help him feel more confident when communicating with hearing individuals.

**What didn't / was confusing:**

My partner did not report any specific problems with navigation or understanding the application. However, he suggested improving the user interface because he felt it could have more personality and visual appeal.

**What they'd want next:**

My partner would like a more polished and distinctive user interface while keeping the application simple and accessible. Based on his feedback, I plan to improve the color scheme, typography, spacing, and overall visual design without making the application more complicated.

**What I learned:**

This feedback showed me that a communication application should not only be functional but also comfortable and enjoyable to use. My partner appreciated the simplicity and communication options, so I want to preserve those strengths while improving the visual design.

The feedback also helped me identify an important next step for Product 3: improving the user experience rather than adding unnecessary features.

**Testing limitations:**

The feedback session established my partner's initial reaction to the prototype, but it did not verify the reliability of Live Captions or measure how much time the application saves during real-world conversations. My **December 17 simulator test** later demonstrated basic speech recognition with my own voice; this does not replace testing the feature with my partner. The rubric also requires a second verified direct quote.

---

## 11. Team (pairs only)

[If working in a pair, add the table below with actual responsibilities. If working solo, mark this section “Not applicable — solo project,” if the instructor permits.]

| Teammate | What I did (discovery, features, files) |
|---|---|
| [Name, if applicable] | [Actual contributions] |

---

## 12. What We Learned

**Learning so far:** I originally imagined a live-captioning application with many automated features. Interviewing Participant A showed that his trusted method is already a simple, offline Notes workflow. His largest reported difficulty is often another hearing person's unfamiliarity with—or unwillingness to participate in—written communication. Better technology cannot guarantee that cooperation. A separate hard-of-hearing self-discovery reflection highlighted different needs: reading group speech, identifying speakers, and reviewing missed captions while focused on coding.

**Design decision and feedback:** Instead of assuming one communication workflow suits everyone, I built **one native iOS app with two large, labeled mode buttons**: **Notebook / Write & Show** and **Microphone / Live Captions**. The buttons describe activities rather than labeling users as Deaf or hard of hearing. Participant A tried the prototype on December 5 and liked the options, but further usability and real-world testing are still needed.

**How I investigated:** Interviewed the primary Deaf participant, wrote a current-workflow map from a package-pickup example, gathered self-discovery notes about group conversations, used the course's spec template, and used AI assistance to structure findings and distinguish confirmed evidence from assumptions.

**What AI could get wrong:** Generated direct quotes, invented numerical costs, interpreting a willingness-to-accommodate problem as solely technological, assuming Participant A wants a unified two-mode app, or claiming Expo inherently offers fully offline, reliable live speech recognition. No feature is validated just because it looks promising on a mockup.

**December 17 debugging breakthrough:** I initially saw `Failed to initialize recognizer` in an **iOS 27.2 Simulator**. Testing in an **iOS 26.1 Simulator** allowed OpenConversation to pick up my voice and display live recognized text. This taught me to compare testing environments before assuming that all failures come from my Swift code. It does not establish the exact root cause of the newer simulator failure.

**What I'd do differently / next:** Verify the interview date and exact partner quotes; confirm the current workflow with Participant A; measure the effects of communication barriers; record the successful Live Captions test; improve continuous captioning and transcript retention; test on a physical device when practical; and update the UI based on feedback. See [LEARNING.md](LEARNING.md) for detailed notes.

**Status:** Product 2 prototype and partner feedback documented. Product 3 **basic Live Captions speech recognition works in the iOS 26.1 Simulator**, while longer-session listening, real-device testing, and UI improvements remain in progress.
