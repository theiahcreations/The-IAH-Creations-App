# The IAH Creations App (v5.0.0)

converted from HTML/JS to **Flutter** for Native Performance and Google Play Store deployment.

## Features

- **Gemini 2.0 AI**: Smart coding assistant and chatbot.
- **Firebase Backend**: Secure auth and database.
- **Voice Engine**: Speech-to-Text and TTS.
- **Template Marketplace**: Buy/Sell templates.
- **Automated Deployment**: GitHub Actions directly to Google Play Store.

## Project Structure

```
lib/
├── models/         # Data models
├── screens/        # UI Screens
├── services/       # AI, Firebase, Voice services
├── utils/          # Constants and Themes
├── widgets/        # Reusable UI components
└── main.dart       # Entry point
```

## Setup

1. **API Keys**: Add your Gemini API Key in `lib/services/ai_service.dart` (or use `.env`).
2. **Firebase**: download `google-services.json` to `android/app/`.
3. **Run**: `flutter run`

## Deployment

Automated via GitHub Actions.

1. Add `PLAY_STORE_UPLOAD_KEY` (Base64) to GitHub Secrets.
2. Add `GOOGLE_SERVICES_JSON` (Base64) to GitHub Secrets.
3. Push to `main` branch.
