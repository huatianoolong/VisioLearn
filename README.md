# VisioLearn
VisioLearn is a Flutter-based mobile application that helps users learn by seeing the world around them.
Using computer vision and AI, the app detects objects through the camera, explains them, and translates the information into the user’s preferred language.

## Key Features
- **Camera Object Recognition**: Identify real-world objects instantly using AI vision.
- **Multilingual Learning**: Seamless switching between English and Bahasa Melayu.
- **Wisdom Box & Brain Challenge**: Contextual facts and HOTS learning to reinforce knowledge.
- **Learning History**: Automatically tracks discovered objects for revision.
- **Educational Focus**: Designed for students and learners to explore the environment interactively.

## Technology & APIs
- **Flutter**: Cross-platform mobile development
- **Google Gemini API**: AI reasoning and content generation
- **Provider**: State Management

This project uses external AI services that require API keys. For security reasons, API keys are **NOT** included in this repository.

## Prerequisites
- Flutter SDK (3.x or higher)
- Android Studio / VS Code
- Android device or emulator (physical device recommended for camera and AI features)

## Getting started
1. Clone the repository
2. Copy `.env.example` to `.env`
3. Add your Gemini API key to `.env`
4. Run `flutter pub get`
5. Run `flutter run`

