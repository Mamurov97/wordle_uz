# Project Overview

This is a Flutter project for a Wordle-like game called "WordleUz". It is a simple quiz game where users guess a word. The project is structured to support multiple platforms including Android, iOS, web, and desktop.

## Technologies Used

*   **Frontend:** Flutter
*   **State Management:** Riverpod, Flutter Hooks
*   **Backend:** Supabase (PostgreSQL)
*   **Local Storage:** Hive
*   **Navigation:** go_router
*   **HTTP Client:** Dio
*   **Functional Programming:** dartz
*   **Code Generation:** Freezed, build_runner, json_serializable
*   **Linting:** very_good_analysis

## Architecture

The project follows a feature-based architecture, with code organized into `src/app`, `src/core`, and `src/features` directories. It uses Riverpod for dependency injection and state management, which promotes a clean and scalable architecture.

# Building and Running

To build and run the project, you will need to have the Flutter SDK installed.

1.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

2.  **Run the code generator:**
    ```bash
    flutter pub run build_runner build
    ```

3.  **Run the app:**
    ```bash
    flutter run
    ```

## Development Conventions

*   **State Management:** The project uses Riverpod for state management. State is exposed through providers, and UI widgets listen to these providers to rebuild when the state changes.
*   **Immutability:** Freezed is used to generate immutable data classes, which helps to prevent bugs and makes the state of the application more predictable.
*   **Linting:** The project uses `very_good_analysis` to enforce a strict set of linting rules, ensuring high code quality and consistency.
*   **Testing:** Unit tests are written using `flutter_test` and `mocktail`. The project has tests for the game logic, and it is expected that new features will also be covered by tests.
