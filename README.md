# Travel Companion

A travel companion app with AI-powered audio guides and AR navigation.

## Features

- 🗺️ AI-powered audio guides for scenic spots
- 🔍 Explore nearby attractions
- 🎧 Audio playback with background support
- 🗺️ Route planning and navigation
- 📱 AR navigation for immersive experience
- 💬 AI chat companion for travel assistance
- 📥 Offline download support

## Tech Stack

- **Framework**: Flutter 3.19+
- **Language**: Dart 3.2+
- **State Management**: Riverpod
- **Navigation**: Go Router
- **Database**: Supabase + SQLite
- **Audio**: Just Audio + Audio Service
- **AR**: ARCore

## Getting Started

### Prerequisites

- Flutter SDK 3.19 or higher
- Dart SDK 3.2 or higher
- Android Studio / VS Code

### Installation

1. Clone the repository:
```bash
git clone https://github.com/ventrue/travel-companion.git
cd travel-companion
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart              # App entry point
├── app.dart               # App configuration
├── core/                  # Core modules
│   ├── model/             # Data models
│   ├── theme/             # Theme and styling
│   └── supabase/          # Supabase client
└── feature/               # Feature modules
    ├── home/              # Home screen
    ├── explore/           # Explore screen
    ├── profile/           # Profile screen
    └── settings/          # Settings screen
```

## Configuration

Create a `.env` file in the root directory with your Supabase credentials:

```
SUPABASE_URL=your-supabase-url
SUPABASE_ANON_KEY=your-anon-key
```

## License

MIT License
