# V5 update

User-supplied photographs are bundled locally: 10 scenario images and 3 onboarding images, plus the supplied logo and a cropped logo mark. All 10 scenarios have scripted content in all five languages (50 combinations). The splash uses scale, fade, slide and a progress animation for 2.8 seconds. No Firebase. The photos were supplied by the user; distribution rights have not been verified. Flutter build and tests have not been run in this environment.

# Velora V5 — Learn. Speak. Connect.
A simple Flutter Android app for contextual language learning. Material 3, Cubit, Hive, and an optional Gemini development proxy.

## Run on Windows
Install Flutter (stable, preferably Flutter 3.27 or newer), Android Studio/SDK, and Python 3.10+. Run `flutter doctor` and start an Android emulator. Open PowerShell in this folder:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1
flutter run
```
The setup creates Flutter's standard Android scaffold (including Gradle wrapper) locally and configures permissions. Existing Dart source and pubspec are retained by `flutter create` without `--overwrite`. On macOS/Linux use `bash setup.sh`.

Offline mode works without an API key: enter your name, answer three questions, select topics, open a scenario, type a reply, save words, finish the session, and check Progress. The offline lessons use fixed dialogue scripts and two sample grammar rules; they are not AI-generated. The three-question quiz is a rough placement estimate, not a certified language test.

## Enable real AI (optional)
Create a Gemini API key in Google AI Studio. In a separate PowerShell terminal:

```powershell
$env:GEMINI_API_KEY="YOUR_KEY"
$env:GEMINI_MODEL="gemini-2.5-flash"
python server/server.py
```
Choose a model available to your API account if the default is unavailable. In the Flutter terminal:

```powershell
flutter run --dart-define=VELORA_API_URL=http://10.0.2.2:8080/api/tutor
```
On a physical Android device connected by USB, use `adb reverse tcp:8080 tcp:8080`, then run with `--dart-define=VELORA_API_URL=http://127.0.0.1:8080/api/tutor`. Debug builds permit HTTP only for development; production requires a deployed HTTPS endpoint with authentication, rate limits and abuse protection. The proxy is local-only by default. Do not publish your API key. The app sends the quiz answers or conversation history, level and saved vocabulary to the AI endpoint in online mode; profile name is not included.

## Architecture
- `lib/main.dart`: app initialization, theme and root navigation.
- `lib/models/lesson.dart`: interface, mixin and ten scripted lesson definitions.
- `lib/cubits/learning_cubit.dart`: profile, vocabulary, progress and theme state.
- `lib/cubits/chat_cubit.dart`: asynchronous chat state, retry and offline fallback.
- `lib/services/storage.dart`: encrypted Hive, key in Android secure storage.
- `lib/services/ai_service.dart`: HTTP API and offline lesson logic.
- `lib/screens/`: onboarding, assessment, interests, home, practice, chat, vocabulary, progress and profile.
- `server/server.py`: Gemini proxy, assessment and constrained conversation prompts.

UI → Cubit → Service → Hive / HTTP. The placement result feeds subsequent conversation generation. Strict vocabulary mode checks the assistant role-play message against saved Unicode word tokens on the server; grammar tips and translations are intentionally exempt. Strict mode needs saved words and an online endpoint. For very small vocabularies, the fallback question may be unnatural.

## Dependencies
`flutter_bloc` (state), `hive` and `hive_flutter` (local persistence), `http` (API), `flutter_secure_storage` (key protection), `flutter_test` (tests). No Firebase account needed. Offline lesson scripts are bundled in Dart; saved words, profile and progress persist in encrypted Hive. Conversation transcripts are session-only.

## Verification
After setup, run `flutter analyze`, `flutter test`, and `flutter run`. If Flutter generates a default counter widget test, remove `test/widget_test.dart` (it is not a Velora test). Android SDK and Flutter were not available in the generation environment: APK compilation, emulator and real API integration have not been verified.

## Demo checklist
1. Complete onboarding and show the assigned level and interests.
2. Open café practice and send `I wants coffee`.
3. Save coffee, milk or bill; complete the session.
4. Show Vocabulary and Progress; restart to verify persistence.
5. Enable AI endpoint, start a new conversation, try strict mode after saving words.
6. Disconnect the endpoint to demonstrate retry and offline fallback.
7. Toggle dark theme in Profile.

## Future improvements
More robust placement assessment, voice practice, spaced repetition, cloud synchronization and production authentication.

## V2 interface update
Blue visual theme, three introductory pages after the V3 splash, local profile, language selection, learning goals, placement test, lesson detail pages, vocabulary detail and achievement milestones. No Firebase or cloud authentication; a single local learner profile is used. English, French, German, Spanish and Arabic have local quizzes and ten scripted scenarios each. User-supplied photographs decorate scenario cards and onboarding. Chat remains text based. The optional AI backend accepts the selected language; offline practice does not require it. Flutter SDK is required to build and test.

## V3 refactor
Each major screen is now in a separate Dart file. Shared visual components live in `lib/widgets/`: Brand, VeloraLogo, Heading, HeroArt, ScenarioCard, ChatBubble and ChatInput. Shared palette and scenario icons live in `lib/core/`. The animated Flutter splash appears after encrypted storage opens, then after two seconds the root chooses onboarding or the main dashboard according to the saved profile. No extra runtime dependencies or Firebase were added. The logo is a custom vector approximation of the reference. The native Android launch screen remains the default Flutter scaffold. Run `flutter test` for the splash and existing logic tests. This release has not been compiled in the generation environment.

## V4 additions
Choose a learning language during onboarding or in Profile. The UI remains English. Offline lessons are scripted; offline grammar correction covers only two English rules. Online practice supports all five languages with a configured Gemini proxy. The daily goal is two completed sessions; streaks use device-local calendar dates. Saved words and progress are shared across languages. Flashcards reveal meanings on tap. Illustrations are local PNG assets, not stock photography. Flutter build and device tests have not been run in the authoring environment.
