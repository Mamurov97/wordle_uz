# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

WordleUz is an Uzbek language Wordle-style word guessing game built with Flutter. The game features:
- 5 levels with 50 words each
- 6 attempts per word
- Phone authentication (optional) and guest play
- Leaderboard system for registered users
- Dark/Light mode support
- Uzbek keyboard layout support

## Architecture

Following Clean Architecture + Domain Driven Design (DDD):

```
lib/
 ├── src/
 │    ├── core/
 │    │    ├── errors/
 │    │    ├── usecases/
 │    │    ├── utils/
 │    │    ├── constants/
 │    │    └── theme/
 │    ├── features/
 │    │    ├── auth/
 │    │    ├── game/
 │    │    └── leaderboard/
 │    └── app/
 │         ├── router/
 │         ├── localization/
 │         └── app.dart
 └── main.dart
```

## Technology Stack

- **State Management**: Riverpod
- **Routing**: go_router
- **Backend**: Supabase (Auth, Database, Realtime, Storage)
- **HTTP Client**: Dio
- **Code Generation**: Freezed, JsonSerializable
- **UI Utilities**: Flutter Hooks
- **Internationalization**: intl
- **Linting**: Very Good Analysis / Flutter Lints

## Development Commands

### Core Flutter Commands
- `flutter run` - Run app with hot reload
- `flutter run --release` - Run in release mode
- `flutter build apk` - Build Android APK
- `flutter build ios` - Build iOS app
- `flutter build web` - Build web version

### Code Generation
- `dart run build_runner build` - Generate code (models, etc.)
- `dart run build_runner watch` - Watch and auto-generate
- `dart run build_runner build --delete-conflicting-outputs` - Force regenerate

### Testing and Quality
- `flutter test` - Run all tests
- `flutter test test/unit/` - Run unit tests only
- `flutter test test/widget/` - Run widget tests only
- `flutter analyze` - Static analysis
- `flutter pub get` - Install dependencies

## Domain Model

### Entities
- **User**: id, phone, full_name, created_at
- **Word**: id, word, level
- **GameResult**: id, user_id, word, attempts, success, created_at
- **Level**: Contains 50 words, unlocked sequentially

### Value Objects
- **PhoneNumber**: Validated phone number
- **PlayerName**: User's display name
- **WordGuess**: Single word attempt with validation

### Use Cases
- SignInWithPhone, GetTodayWord, SubmitGuess
- GetUserStats, GetLeaderboard

## Game Logic

- 5 levels, each with 50 words
- 6 attempts per word
- Letter states: correct (green), wrong position (yellow), not in word (gray)
- Next level unlocks only after completing previous level
- Scoring system for leaderboard ranking

## Database Schema (Supabase)

```sql
users(id, phone, full_name, created_at)
words(id, word, level)
game_results(id, user_id, word, attempts, success, created_at)
leaderboard(user_id, full_name, total_score, last_played)
```

## Navigation Routes

- `/` - SplashPage
- `/auth` - AuthPage
- `/home` - HomePage (level selection)
- `/game/:levelId` - GamePage
- `/leaderboard` - LeaderboardPage
- `/profile` - ProfilePage

## Development Workflow

1. Set up dependencies and Supabase connection
2. Implement core domain layer
3. Build authentication system
4. Create game mechanics and UI
5. Add leaderboard and user profiles
6. Implement caching and theme system
7. Write comprehensive tests

## Testing Strategy

- **Unit Tests**: Use cases, repositories, game logic
- **Widget Tests**: Game page, leaderboard, auth forms
- **Integration Tests**: Supabase integration, end-to-end flows

## Code Quality

- Use Very Good Analysis for strict linting
- All code must pass `flutter analyze`
- Generate code with build_runner for models
- Follow Clean Architecture principles
- Document complex business logic