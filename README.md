# 📈 Stocks Viewer Flutter App

A modern, cross-platform Flutter application for viewing and managing stock information with real-time data, favorites, and search functionality.

## 🚀 Features

### 📱 Core Features
- **Real-time Stock Data**: Fetch and display current stock prices and changes
- **Favorites Management**: Save and manage favorite stocks with local persistence
- **Search Functionality**: Search stocks by symbol or company name
- **Search History**: Track recent searches (limited to last 10)
- **Pull-to-Refresh**: Refresh stock data with pull gesture
- **Cross-platform**: Works on iOS, Android, and Web

### 🎨 UI/UX Features
- **Custom Tab Navigation**: Animated tab switching between Stocks and Favorites
- **Responsive Design**: Adapts to different screen sizes
- **Loading States**: Smooth loading indicators and placeholders
- **Error Handling**: Graceful error handling with user feedback
- **Custom Fonts**: Montserrat font family for modern typography
- **Company Logos**: Dynamic company logos from reliable image service

### 💾 Data Management
- **Local Database**: SQLite database for favorites and search history
- **API Integration**: Real-time data from external API
- **Offline Support**: Favorites work without internet connection
- **Data Persistence**: All user preferences saved locally

## 🏗️ Architecture

The app follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── stock.dart           # Stock data model
│   └── models.dart          # Barrel exports
├── services/                 # Business logic layer
│   ├── api_service.dart     # API communication
│   ├── database_service.dart # Local storage
│   ├── search_service.dart  # Search functionality
│   ├── stock_service.dart   # Stock data management
│   └── services.dart        # Barrel exports
├── widgets/                  # Reusable UI components
│   ├── company_logo_widget.dart
│   ├── search_bar_widget.dart
│   ├── search_suggestions_widget.dart
│   ├── stocks_list_item_widget.dart
│   ├── stocks_list_widget.dart
│   ├── tab_navigation_widget.dart
│   └── widgets.dart         # Barrel exports
├── screens/                  # Full screen components
│   ├── stocks_viewer_screen.dart
│   └── screens.dart         # Barrel exports
└── constants/                # App constants
    ├── app_constants.dart
    └── constants.dart       # Barrel exports
```

### 🔧 Design Patterns Used
- **SOLID Principles**: Single responsibility, dependency inversion
- **Repository Pattern**: Abstract service interfaces
- **Observer Pattern**: State management with setState
- **Factory Pattern**: Service instantiation
- **Barrel Exports**: Clean import management

## 🛠️ Technologies Used

- **Flutter**: Cross-platform UI framework
- **Dart**: Programming language
- **SQLite**: Local database (via sqflite package)
- **HTTP**: Network requests (via http package)
- **Path**: File system operations

## 📋 Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- iOS Simulator / Android Emulator / Physical device
- Git

## 🚀 Getting Started

### 1. Clone the Repository
```bash
git clone https://github.com/azizbibitov/stocks-viewer-flutter-app.git
cd stocks-viewer-flutter-app
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run the App
```bash
# For iOS Simulator
flutter run

# For Android Emulator
flutter run

# For Web
flutter run -d chrome
```

## 📱 App Structure

### Main Screen (`StocksViewerScreen`)
- **Search Bar**: Search stocks with suggestions and history
- **Tab Navigation**: Switch between Stocks and Favorites
- **Stock List**: Display stock items with real-time data
- **Pull-to-Refresh**: Refresh data from API

### Stock Items
Each stock item displays:
- Company logo (from Clearbit API)
- Stock symbol and company name
- Current price and change percentage
- Favorite toggle (star icon)
- Color-coded changes (green for positive, red for negative)

### Search Features
- **Real-time Search**: Filter stocks as you type
- **Search Suggestions**: Popular stock symbols
- **Search History**: Recent searches (last 10)
- **Clear History**: Option to clear search history

## 🔄 State Management

The app uses Flutter's built-in state management:
- **setState()**: For UI updates
- **StatefulWidget**: For components with state
- **Controllers**: For form inputs and animations
- **Local Database**: For persistent state

## 🗄️ Database Schema

### Search History Table
```sql
CREATE TABLE search_history (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  query TEXT NOT NULL,
  timestamp INTEGER NOT NULL
);
```

### Favorites Table
```sql
CREATE TABLE favorites (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  symbol TEXT UNIQUE NOT NULL,
  timestamp INTEGER NOT NULL
);
```

## 🌐 API Integration

The app fetches stock data from:
- **Base URL**: `https://mustdev.ru/api/stocks.json`
- **Company Logos**: `https://logo.clearbit.com/{domain}`

## 🎨 UI Components

### Custom Widgets
- **CompanyLogoWidget**: Displays company logos with fallbacks
- **SearchBarWidget**: Custom search input with back arrow
- **TabNavigationWidget**: Animated tab navigation
- **SearchSuggestionsWidget**: Search suggestions and history
- **StocksListItemWidget**: Individual stock item display

## 📊 Performance Features

- **Image Caching**: Efficient image loading with placeholders
- **Lazy Loading**: Load data only when needed
- **Memory Management**: Proper disposal of controllers
- **Error Boundaries**: Graceful error handling

## 🧪 Testing

To run tests:
```bash
flutter test
```

## 📦 Building for Production

### iOS
```bash
flutter build ios
```

### Android
```bash
flutter build apk
```

### Web
```bash
flutter build web
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Aziz Bibitov**
- GitHub: [@azizbibitov](https://github.com/azizbibitov)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Clearbit for company logo API
- The Flutter community for inspiration and resources

---

⭐ **Star this repository if you found it helpful!**
