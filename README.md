# Bangla Calendar AI: Next-Gen Panjika

A sophisticated Bengali calendar application with AI assistant, AR compass, and modern glassmorphism UI.

## Features

### 🌅 Smart Calendar
- Complete Bengali calendar with Panchanga elements
- Tithi, Nakshatra, Yoga, Karana calculations
- Regional festivals and holidays
- Moon phase information

### 🤖 AI Astrology Assistant
- Bengali language chatbot for astrology queries
- Natural language processing for auspicious timing
- Personalized recommendations
- Local LLM support (TensorFlow Lite)

### 🧭 AR Compass
- Augmented reality view with camera overlay
- Qibla direction for Muslim users
- Puja direction for Hindu rituals
- Real-time compass with cardinal directions

### 🔔 Smart Notifications
- Text-to-speech event announcements
- Location-based festival alerts
- Customizable notification schedules
- WorkManager for reliable background tasks

### 🎨 Modern UI/UX
- Glassmorphism design with Material 3
- True black OLED-optimized dark mode
- Smooth animations and transitions
- Bengali font support (Kalpurush, Noto Sans)

## Architecture

- **Clean Architecture** with separation of concerns
- **Riverpod 2.0** for state management
- **Isar Database** for fast local storage
- **Flutter 3.0+** with Material 3

## Tech Stack

- **Framework**: Flutter (Latest Stable)
- **State Management**: flutter_riverpod
- **Database**: Isar (NoSQL)
- **AI**: Google Gemini API + TensorFlow Lite
- **Location**: Geolocator + Geocoding
- **Camera**: Camera package for AR
- **Notifications**: flutter_local_notifications
- **Background Tasks**: WorkManager
- **Monetization**: Google Mobile Ads

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   ├── themes/
│   ├── utils/
│   └── errors/
├── data/
│   ├── models/
│   ├── repositories/
│   └── datasources/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── pages/
    ├── widgets/
    └── providers/
```

## Getting Started

1. **Prerequisites**
   - Flutter SDK 3.0+
   - Android SDK for Android development
   - Xcode for iOS development

2. **Installation**
   ```bash
   git clone <repository-url>
   cd bangla_calendar_ai
   flutter pub get
   flutter run
   ```

3. **Configuration**
   - Add Google Gemini API key in `lib/core/constants/app_constants.dart`
   - Configure Google Mobile Ads for monetization
   - Set up proper font assets for Bengali support

## Key Features Implementation

### Smart Stack Widget
- Time-based content rotation:
  - **Morning (6AM-12PM)**: Shows Tithi and Panchanga
  - **Afternoon (12PM-6PM)**: Shows Shubh Muhurat
  - **Evening/Night (6PM-6AM)**: Shows next day's alerts

### Geo-Festivals
- Auto-detects user location
- Shows region-specific festivals
- Supports Kolkata, Dhaka, Sylhet regions

### AI Assistant
- Natural language processing in Bengali
- Answers queries like "Is today good for marriage?"
- Provides personalized recommendations
- Works offline with local LLM

### AR Compass
- Camera-based AR view
- Real-time compass overlay
- Religious direction indicators
- 60 FPS smooth updates

## Monetization

- **Freemium Model**: Basic features free, AI features premium
- **Native Ads**: Non-intrusive banner ads in scroll lists
- **Premium Version**: Ad-free experience + unlimited AI queries

## Google Play Compliance 2025

- **Location**: Coarse location only (approximate)
- **Notifications**: Runtime permission with explanation
- **Accessibility**: Full TalkBack support for visually impaired
- **Privacy**: No personal data collection without consent

## Performance Optimizations

- **Lazy Loading**: Calendar data loaded on demand
- **Efficient Database**: Isar for fast queries
- **Memory Management**: Proper widget disposal
- **Battery Optimization**: Efficient background tasks

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Bengali calendar calculations from traditional Panchanga
- AI powered by Google Gemini
- Open-source Flutter community
- Bengali font contributors