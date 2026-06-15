# MovieApp

A Flutter app for exploring movie-related content with a tab-based interface for movies, people, search, settings, and a home section.

## Features

- Bottom navigation with `Home`, `Movie`, `People`, `Search`, and `Settings`
- Movie list and movie detail screens
- Popular people list and person detail screens
- Product and search screens for additional browsing
- Provider-based state management in parts of the app
- HTTP-powered data fetching

## Project Structure

- `lib/main.dart`:
  Application entry point
- `lib/async_module/`:
  Main app flow, API screens, bottom navigation, movie and people modules
- `lib/basic_module/`:
  Basic UI practice screens
- `lib/state_module/`:
  State management practice screens
- `lib/the_movie_module/`:
  Additional movie models and services

## Getting Started

### Prerequisites

- Flutter SDK installed
- A connected Android device, emulator, or another supported Flutter target

### Install dependencies

```bash
flutter pub get
```

### Run the app

```bash
flutter run
```

## API Key

The project uses `lib/api_key.dart` for API access. If you want to use your own key, update that file before running the app.

## Dependencies

Main packages used in this project:

- `provider`
- `http`
- `cached_network_image`
- `persistent_bottom_nav_bar_v2`
- `url_launcher`
- `google_fonts`
- `carousel_slider`
- `skeletonizer`

## Notes

- This repository contains multiple learning modules inside one Flutter project.
- The current app entry point runs the API-based module from `lib/main.dart`.
