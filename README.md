# MundoLibro

> A French-language online bookstore experience built with Flutter.

## Overview

MundoLibro is a Flutter bookstore application with a French interface. Readers explore a catalogue, consult details and reviews, save favourites and complete a simulated purchase.

All data is local: books come from a bundled JSON file, and no remote back end or real payment service is connected.

## Project Objectives

- Recreate the complete journey of an online bookstore.
- Make books easy to find through search, filters and sorting.
- Offer a comfortable reading-inspired interface in light and dark themes.
- Keep the project runnable without any external service.

## Features

### Catalogue

- Book catalogue with filters and sorting
- Search
- Book details with reviews

### Personal Space

- Favourites
- Personal library
- Profile
- Notifications

### Purchase

- Cart saved on the device
- Simulated checkout

### Appearance

- Light and dark themes

## Technologies Used

| Technology | Usage |
|---|---|
| Flutter | Cross-platform UI framework (Material Design) |
| Dart `^3.6.1` | Programming language |
| provider | State management |
| shared_preferences | Saved user, cart and notifications |
| carousel_slider | Highlighted book carousel |
| flutter_staggered_animations | Progressive list animations |
| cached_network_image | Cached remote images |
| intl and flutter_localizations | French formatting and localisation |

`shimmer` and `uuid` are also declared in `pubspec.yaml` but are not imported by the current code.

## UI/UX Design

The interface pairs fresh green tones with an orange accent `#FF9800`. Book covers lead the layout, supported by a carousel, staggered animations and consistent cards. Both light and dark themes are provided.

## Project Architecture

The application loads `assets/data/books.json` through a local data layer and shares state through providers. Screens focus on presentation, while the cart, the user and notifications are saved with `shared_preferences`. Further technical notes are available in [DEVELOPMENT.md](DEVELOPMENT.md).

## Installation

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart `^3.6.1`
- Android Studio, Xcode or Chrome, depending on the target platform
- Git

### Setup

```bash
git clone https://github.com/dhiasaied/mundolibro.git
cd mundolibro/mundolibro
flutter pub get
```

## Getting Started

List the available devices, then launch the app:

```bash
flutter devices
flutter run
```

Run it in the browser:

```bash
flutter run -d chrome
```

Create release builds:

```bash
flutter build apk --release   # Android
flutter build web --release   # Web
```

Check the code with the static analyzer:

```bash
flutter analyze
```

## Project Structure

```text
mundolibro/
├── assets/data/books.json                          # Book catalogue
├── assets/books/                                   # Book covers
├── lib/                                            # Application source code
├── test/                                           # Application and widget tests
├── android/, ios/, web/, windows/, macos/, linux/  # Platform projects
├── DEVELOPMENT.md                                  # Development notes
└── pubspec.yaml                                    # Dependencies and assets
```

## Configuration

No API key or environment variable is required. The catalogue is edited in `assets/data/books.json`, with covers in `assets/books/`.

## Screenshots & Preview

Screenshots have not been added to this repository yet. To preview the project, run it locally as described in [Getting Started](#getting-started).

## Video Presentation

No video presentation is currently available for this project.

## Performance & Optimization

- The catalogue and its covers are bundled with the application.
- Remote images are cached.
- The cart is restored locally without a network request.

## Responsive Design

Flexible Flutter layouts adapt the catalogue and detail screens to the available space across mobile, web and desktop targets.

## Security

Sign-in and checkout are simulated, and no payment detail is transmitted. Local data is stored with `shared_preferences`, which is not encrypted; real accounts would require a secure back end.

## Future Improvements

- Connect the catalogue and orders to a back end.
- Add real authentication and online payment.
- Synchronise favourites and the library between devices.
- Offer the interface in additional languages.

## Author

**Dhia Eddine Saied** - Full Stack Developer and UI/UX Designer

- GitHub: [@dhiasaied](https://github.com/dhiasaied)
- LinkedIn: [saied-dhia](https://www.linkedin.com/in/saied-dhia/)
- TikTok: [@devdhia](https://www.tiktok.com/@devdhia)

## License

© Dhia Eddine Saied — All Rights Reserved.
