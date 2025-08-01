# 🌤️ Flutter Weather Forecast App

A clean, modern weather application built with Flutter that provides current weather conditions and 5-day forecasts for any city worldwide.

## ✨ Features

- **Current Weather**: Real-time weather data with temperature, humidity, and conditions
- **5-Day Forecast**: Detailed hourly forecasts for the next 5 days
- **City Search**: Search weather for any city worldwide
- **Unit Toggle**: Switch between Celsius and Fahrenheit
- **Weather Icons**: Visual weather condition indicators
- **Dark Mode**: Automatic theme switching
- **Error Handling**: Graceful error states with retry options
- **Pull to Refresh**: Easy data updates

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- OpenWeatherMap API key (free at [openweathermap.org](https://openweathermap.org/api))

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter-weather-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up API key**
   - Get your free API key from OpenWeatherMap
   - Create a `.env` file in the root directory:
   ```
   OPENWEATHER_API_KEY=your_api_key_here
   ```

4. **Generate code**
   ```bash
   flutter packages pub run build_runner build
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

## 🏗️ Architecture

This app follows clean architecture principles with:

- **Repository Pattern** for data access
- **Riverpod** for state management
- **Freezed** for immutable data models
- **GoRouter** for navigation
- **Test-Driven Development** approach

### Project Structure
```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models with JSON serialization
├── repositories/             # API communication layer
├── providers/                # State management with Riverpod
├── screens/                  # UI screens
├── widgets/                  # Reusable components
└── theme/                    # App theming
```

## 🧪 Testing

Run tests with:
```bash
flutter test
```

The project includes:
- Unit tests for models and repositories
- Widget tests for UI components
- Integration tests for user flows
- Mock implementations for testing

## 🔧 Development Commands

```bash
# Watch for changes and auto-generate code
flutter packages pub run build_runner watch

# Format code
flutter format .

# Analyze code
flutter analyze

# Build for release
flutter build apk --release
```

## 🌐 API Integration

Uses OpenWeatherMap API for:
- Current weather data
- 5-day forecast with 3-hour intervals
- Weather condition icons
- Support for metric and imperial units

## 🚨 Troubleshooting

**Code generation issues:**
```bash
flutter clean
flutter pub get
flutter packages pub run build_runner build --delete-conflicting-outputs
```

**API key problems:**
- Ensure your API key is active (can take a few minutes after creation)
- Check the `.env` file format
- Verify your OpenWeatherMap account isn't rate-limited

## 📱 Screenshots

*Add screenshots of your app here to showcase the UI*

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Write tests for your changes
4. Implement your feature
5. Ensure tests pass
6. Submit a pull request

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🙏 Acknowledgments

- [OpenWeatherMap](https://openweathermap.org/) for weather data
- Flutter and Dart teams for the excellent framework
- Riverpod community for state management solutions

---

*Built with Flutter following modern development practices*