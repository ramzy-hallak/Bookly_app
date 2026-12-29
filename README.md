# Bookly

A Flutter book store app built with Clean Architecture. Bookly fetches real books from the Google Books API, caches them locally with Hive for instant offline display, and presents them in a dark, polished UI.

## Features


- Featured books horizontal list with infinite pagination (loads more at 70% scroll)
- Newest books vertical list, sorted by publication date
- Book details screen with rating, price and similar books
- Search screen
- Shimmer loading placeholders
- Offline caching with Hive (featured and newest boxes)
- Cached network images with placeholder and error states

## Tech Stack

- Flutter / Dart
- Clean Architecture (data / domain / presentation, feature-first)
- Cubit (flutter_bloc) for state management
- Dio for REST API calls (Google Books API)
- dartz Either / Failure for error handling
- Hive for local caching
- GetIt for dependency injection
- go_router for navigation
- Google Fonts

## Architecture

- **Domain**: BookEntity, abstract HomeRepo contract, and use cases (one operation per file)
- **Data**: BookModels (JSON to Entity), remote data source (Google Books API), local data source (Hive), and HomeReposImpl which reads local first and falls back to remote
- **Presentation**: Cubits emit Loading / Success / Failure states, BlocBuilders render the UI

## Screenshots

<img width="1152" height="2048" alt="image" src="https://github.com/user-attachments/assets/52afe86b-029b-4db4-ba7c-15763e5fb73a" />

<img width="1008" height="2128" alt="image" src="https://github.com/user-attachments/assets/f9579058-c243-40d5-82ea-4b0c76f214a9" />

## Getting Started

```bash
flutter pub get
flutter run --dart-define=BOOKS_API_KEY=your_key_here
```

Get a free key from Google Cloud Console with the Books API enabled. Never commit your API key to the repository.
