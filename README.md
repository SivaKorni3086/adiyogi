# Adiyogi

A Flutter application for yoga and wellness by Isha Foundation, featuring video streaming, wallpaper downloads, and spiritual content.

## Features

- 🎥 **Video Player**: Full-screen looping video player with overlay action buttons
- 🖼️ **Wallpaper Gallery**: Carousel-style wallpaper browser with phone frame overlay and download to DCIM folder
- 🧭 **Persistent Navigation**: Bottom navigation bar with independent navigation stacks per tab
- 🌍 **Multi-locale Support**: Internationalization for English, Hindi, Tamil, Telugu (and more)
- 🎨 **Custom Theming**: Comprehensive theme system with light/dark mode support
- 🔄 **State Management**: Riverpod with code generation for type-safe state management
- 🌐 **API Layer**: Dio-based HTTP client with retry logic, interceptors, and structured error handling

## Tech Stack

### Core
- **Flutter**: SDK >=3.5.0
- **Dart**: Modern Dart with null safety

### State Management
- `hooks_riverpod` ^2.6.1 - State management with hooks
- `flutter_hooks` ^0.21.2 - React hooks for Flutter
- `riverpod_annotation` ^2.3.5 - Code generation for Riverpod
- `riverpod_generator` ^2.4.0 - Build runner for Riverpod

### Navigation
- `go_router` ^16.2.1 - Declarative routing with deep linking support

### Networking
- `dio` ^5.4.3+1 - HTTP client with interceptors
- `connectivity_plus` ^7.0.0 - Network connectivity checking
- `talker_dio_logger` ^5.0.1 - Network request logging

### Media
- `video_player` (custom git) - Video playback
- `cached_network_image` ^3.4.0 - Efficient image loading and caching
- `flutter_svg` ^2.2.1 - SVG rendering

### Localization
- `slang` ^4.7.2 - Type-safe i18n with code generation
- `slang_flutter` ^4.7.0 - Flutter integration for Slang

### Storage & Utilities
- `path_provider` ^2.1.4 - File system paths
- `mmkv` ^2.3.0 - Fast key-value storage
- `url_launcher` ^6.2.6 - Launch URLs and external apps

### Logging
- `talker` ^5.0.1 - Comprehensive logging solution
- `talker_flutter` ^5.0.1 - Flutter integration
- `talker_riverpod_logger` ^5.0.1 - Riverpod state logging

## Project Structure

```
lib/
├── main.dart                          # App entry point with initialization
│
├── common/                            # Shared utilities and infrastructure
│   ├── assets/                        # App assets
│   │   ├── common_asset.dart          # Asset path constants
│   │   ├── fonts/                     # Custom fonts (Geist, Trirong)
│   │   └── images/                    # Images (PNG, SVG)
│   │       ├── png/                   # PNG assets
│   │       └── svg/                   # SVG icons
│   │
│   ├── config/
│   │   └── environment_config.dart    # Environment configuration
│   │
│   ├── extensions/                    # Dart extensions
│   │   ├── build_context_extensions.dart  # BuildContext helpers
│   │   ├── common_extensions.dart     # Common type extensions
│   │   ├── extensions.dart           # Re-exports
│   │   └── widget_extensions.dart    # Widget extensions
│   │
│   ├── providers/
│   │   ├── api_client_provider.dart  # Dio HTTP client provider
│   │   └── api_client_provider.g.dart # Generated code
│   │
│   ├── results/
│   │   └── api_results.dart          # Result<T, E> sealed class for API responses
│   │
│   ├── router/
│   │   ├── app_route_path.dart       # Route path enum with deep linking
│   │   └── app_router.dart           # GoRouter configuration
│   │
│   ├── services/
│   │   ├── app_dispositions.dart     # App cleanup/disposal
│   │   ├── app_initializations.dart  # App initialization logic
│   │   └── logger.dart               # Logger setup
│   │
│   ├── themes/                        # Theming system
│   │   ├── app_theme.dart            # Theme configuration
│   │   ├── color_themes/             # Color theme definitions
│   │   │   ├── app_colors.dart       # Main color theme
│   │   │   ├── background_color_theme.dart
│   │   │   ├── border_color_theme.dart
│   │   │   ├── icon_color_theme.dart
│   │   │   └── text_color_theme.dart
│   │   ├── text_themes/
│   │   │   └── app_text_theme.dart   # Typography theme
│   │   └── theme_primitives/          # Base theme primitives
│   │       ├── color_primitives.dart
│   │       └── typography_primitives.dart
│   │
│   ├── types/
│   │   ├── animation_effects.dart    # Animation type definitions
│   │   └── common_types.dart         # Common type definitions
│   │
│   ├── utils/
│   │   └── api_helper_util.dart      # API utility functions
│   │
│   └── widgets/                       # Reusable widgets
│       ├── app_bottom_nav_bar.dart   # Bottom navigation bar
│       ├── app_text/                 # Text widget variants
│       ├── common_buttons.dart       # Button components
│       ├── loader.dart               # Loading indicators
│       ├── pressable.dart            # Pressable wrapper
│       ├── styled_text/              # Styled text components
│       └── svg_icon.dart             # SVG icon widget
│
├── home/                              # Home feature module
│   ├── routes/
│   │   └── home_routes.dart          # Home tab routes
│   └── screens/
│       └── home_screen.dart          # Video player home screen
│
├── wallpapers/                        # Wallpaper feature module
│   ├── api/
│   │   └── wallpaper_api.dart        # Wallpaper API client
│   ├── providers/
│   │   ├── wallpaper_provider.dart  # Wallpaper state management
│   │   └── wallpaper_provider.g.dart # Generated code
│   ├── routes/
│   │   └── wallpaper_routes.dart    # Wallpaper tab routes
│   └── screens/
│       └── wallpaper_screen.dart     # Wallpaper carousel screen
│
├── songs/                              # Songs/Chants feature module
│   ├── routes/
│   │   └── songs_routes.dart        # Songs tab routes
│   └── screens/
│       └── profile_screen.dart       # Placeholder screen
│
└── translations_generated/            # Generated i18n code (auto-generated)
    ├── translations.g.dart           # Main translation file
    ├── translations_en.g.dart        # English translations
    ├── translations_hi.g.dart       # Hindi translations
    ├── translations_ta.g.dart       # Tamil translations
    └── translations_te.g.dart       # Telugu translations

translations/                           # Translation source files
├── en.json                            # English
├── hi.json                            # Hindi
├── ta.json                            # Tamil
└── te.json                            # Telugu
```

## Getting Started

### Prerequisites

- Flutter SDK >=3.5.0
- Dart SDK >=3.5.0
- Android Studio / VS Code with Flutter extensions
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/SivaKorni3086/adiyogi.git
   cd adiyogi
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code** (required for Riverpod, Slang, JSON serialization)
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## Code Generation

This project uses code generation for:
- **Riverpod providers** (`riverpod_generator`)
- **Internationalization** (`slang_build_runner`)
- **JSON serialization** (`json_serializable`)

### Generate code

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Watch mode (auto-regenerate on file changes)

```bash
dart run build_runner watch --delete-conflicting-outputs
```

## Architecture

### Navigation

- **GoRouter** with `StatefulShellRoute.indexedStack` for persistent bottom navigation
- Each tab (Home, Wallpaper, Songs) maintains its own navigation stack
- Deep linking support via `AppRoutePath` enum
- Full-screen routes bypass bottom nav using `rootNavigatorKey`

### State Management

- **Riverpod** with code generation (`@riverpod` annotation)
- Providers organized by feature module
- Sealed classes (`Result<T, E>`) for API response handling
- Async providers for data fetching

### API Layer

- **Dio** HTTP client with:
  - Automatic retry logic for transient errors
  - Request/response interceptors
  - Talker integration for network logging
  - Structured error handling with `ApiException`

### Theming

- Custom theme system with:
  - Light/dark mode support
  - Color themes (background, text, icon, border)
  - Typography themes
  - Extension methods for easy access (`context.bgColorTheme`, etc.)

### Localization

- **Slang** for type-safe translations
- Supported locales: English, Hindi, Tamil, Telugu
- Generated code provides autocomplete and type safety
- Translation files in `translations/*.json`

## Key Features Implementation

### Video Player (Home Screen)

- Full-screen looping video with autoplay
- Four overlay action buttons (Diya, Om, Rudraksha, WhatsApp)
- Stack-based layout for button positioning

### Wallpaper Gallery

- Carousel-style image browser with "coverflow" effect
- Phone frame overlay for preview
- Download to DCIM/Adiyogi folder (Android)
- Progress tracking and error handling

### Bottom Navigation

- Persistent navigation stacks per tab
- Gradient overlay for visual integration
- Custom icons and labels
- Smooth transitions between tabs

## Development Guidelines

- Follow the existing code structure and naming conventions
- Use Riverpod for state management
- Generate code after adding new providers or translations
- Keep feature modules self-contained
- Use sealed classes for state unions (e.g., `WallpaperDownloadState`)

## License

This project is private and proprietary.

## Contributing

This is a private repository. For contributions, please contact the maintainers.
