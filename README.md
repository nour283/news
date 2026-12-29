# News

A news reader mobile app built with Flutter. It shows featured headlines on the home screen, lets you explore stories by topic, and opens each article in a detail view.

Articles come from the [NewsAPI](https://newsapi.org) service.

## Features

- **Onboarding and splash:** intro screens on first launch.
- **Home:** featured stories and the latest headlines.
- **Explore:** browse stories by topic.
- **Article:** full article view.
- **Navigation:** persistent bottom navigation bar.

## Tech Stack

| Area | Tools |
|---|---|
| Framework | Flutter, Dart (SDK 3.12.2 or later) |
| State management | Cubit (`flutter_bloc`), Provider |
| Networking | Dio, http, with `dartz` for error handling |
| Navigation | persistent_bottom_nav_bar_v2 |
| Responsive UI | flutter_screenutil |

## Project Structure

```
lib/
├── core/
│   ├── constants/   # Assets and colors
│   ├── network/     # API helper, endpoints, error model
│   ├── router/      # App routes
│   └── widgets/     # Shared button and navigation bar
└── features/
    ├── splash/
    ├── onboarding/
    ├── home/        # Featured and headline cubits, models, repository
    ├── explor/      # Explore cubit, model, repository
    └── article/
```

## Getting Started

You need the Flutter SDK (Dart 3.12.2 or later) and a free API key from [newsapi.org](https://newsapi.org).

```bash
git clone https://github.com/nour283/news.git
cd news
flutter pub get
flutter run
```

Set your NewsAPI key in `lib/core/network/end_points.dart`. Do not commit real keys to the repository.

## Author

**Nourhan Mohamed** · [Portfolio](https://nourhan-portfolio-sage.vercel.app) · [LinkedIn](https://www.linkedin.com/in/nourhan-mohamed-baa440254/)
