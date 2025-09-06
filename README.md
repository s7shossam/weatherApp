# Weather Clean Architecture (Flutter)

Small Flutter app demonstrating Clean Architecture with OpenWeather API.

## Features
- Search current weather by city
- Shows city, temperature, condition & description, icon
- Loading & error states
- Saves last searched city (SharedPreferences)
- Clean Architecture + Provider state management

## Architecture
- Domain: `entities`, `repositories` (abstract), `usecases`
- Data: `ApiService`, `RepositoryImpl`, `models`
- Presentation: Provider notifier, pages, widgets

## Setup
1. Clone or create a new Flutter project and replace/add files.
2. Add your OpenWeather API key to `lib/core/env.dart`.
3. Run:
   ```bash
   flutter pub get
   flutter run

## Screenshots
Here are some screenshots of the app:

| Home Screen | Weather Result |Not Found |
|-------------|----------------|----------------|
| ![Home](screenshots/home.png) | ![Result](screenshots/result.png) |![Not found](screenshots/cityNotFound.png) |

