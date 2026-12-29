# Netflix Clone (iOS)

A movie and TV show app in Swift, inspired by Netflix: trending, top-rated and upcoming titles from The Movie Database (TMDB), search, trailers from YouTube, and a personal watchlist that works offline.

> Screenshots: _to add_ (home, title preview with trailer, coming soon, search, my list)

## Features
- **Home** with a hero header and rows of trending and top-rated movies and shows
- **Coming soon** list and a **release calendar**, with reminders added to the iPhone calendar (EventKit)
- **Search** with live results
- **Title preview** with details, cast and the trailer (YouTube)
- **My List:** watchlist and downloads saved with **Core Data**
- Shared design system (colours, type, spacing), loading states, error messages and banners

## Tech stack
Swift · UIKit (programmatic layout) · MVVM · URLSession · TMDB API · YouTube Data API · Core Data · EventKit · WebKit

## Architecture
```
Netflix_Clone/
├── Controllers/  # Tabs (home, coming soon, search, my list) and detail screens
├── ViewModels/   # Title and preview view models
├── Managers/     # API client, content service, Core Data, watchlist, errors
├── Models/       # Title, movie and TV show details, YouTube response
├── Views/        # Cells, hero header, loading view
└── Resources/    # Design system, helpers, extensions
```

## Run it
1. Get your own TMDB API key and read access token, and a YouTube Data API key.
2. Create `Netflix_Clone/Secrets.plist` with three string keys: `TMDB_API_KEY`, `TMDB_API_ACCESS_TOKEN` and `YOUTUBE_API_KEY`. Add it to the app target. It is git-ignored, so your keys stay on your machine.
3. Open `Netflix_Clone.xcodeproj` and run.

_Personal learning project (2024–2025). Not affiliated with Netflix. Movie data and images from TMDB._
