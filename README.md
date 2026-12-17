# Nimbus Weather App

A Flutter weather and city-exploration mobile application for browsing regions, viewing current weather and forecasts, exploring city places, and saving favorite locations.

## Features

- **Authentication:** Login and signup flows with local session storage (`auth_controller`, `local_storage`).
- **Explore Cities & Regions:** Browse cities and regions (`explore_screen`, `get_cities_model`, `get_regions_model`).
- **City Weather & Forecasts:** View detailed weather conditions, multi-day forecasts, and notable city places (`city_detail_screen`, `get_city_weather_model`, `get_city_forecast_model`, `get_city_places_model`).
- **Favorites & Profile:** Save favorite cities for quick access and manage user profile settings.

## Project Structure

```text
lib/
├── controller/   # Controllers (auth, bottom nav, city detail, explore, favorites)
├── model/        # Models (cities, city details, weather, forecasts, places, favorites, regions)
├── services/     # REST API client/endpoints and local storage services
├── utils/        # App colors and asset constants
└── view/         # Splash, auth screens, bottom navigation, and reusable UI components
```

## Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com/AqSa-55dev/Nimbus-weather-App.git
   cd Nimbus-weather-App
   ```

2. **Install dependencies & run:**
   ```bash
   flutter pub get
   flutter run
   ```
