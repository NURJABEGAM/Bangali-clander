# Bangla Calendar AI Project Memory

## Project Overview
This is a sophisticated Bengali calendar application with AI assistant, AR compass, and modern glassmorphism UI.

## Architecture
- Clean Architecture with Riverpod 2.0 for state management
- Isar Database for fast local storage
- Material 3 with Glassmorphism design
- Flutter 3.0+ framework

## Key Features Implemented
1. **Smart Calendar**: Complete Bengali calendar with Panchanga elements
2. **AI Assistant**: Bengali language chatbot for astrology queries
3. **AR Compass**: Camera-based AR with Qibla/Puja directions
4. **Smart Stack Widget**: Time-based content rotation
5. **Geo-Festivals**: Location-based regional festivals
6. **Glassmorphism UI**: Modern design with blur effects

## Important Files and Structure
- `lib/main.dart` - App entry point with ProviderScope
- `lib/core/` - Constants, themes, utilities
- `lib/domain/` - Entities, repositories, use cases
- `lib/data/` - Models, repository implementations, data sources
- `lib/presentation/` - Pages, widgets, providers

## Dependencies
- flutter_riverpod: State management
- isar: Local database
- glassmorphism: UI effects
- camera: AR functionality
- geolocator: Location services
- google_generative_ai: AI integration
- flutter_local_notifications: Notifications
- workmanager: Background tasks

## Build Commands
- `flutter pub get` - Install dependencies
- `flutter run` - Run the app
- `flutter build apk` - Build Android APK
- `flutter build ios` - Build iOS app

## Code Style
- Follows Clean Architecture principles
- Riverpod providers for state management
- Material 3 design guidelines
- Bengali language support with proper fonts

## Notes
- Uses mock data for demonstration
- API keys need to be configured for production
- Supports both light and dark themes
- Optimized for OLED displays with true black