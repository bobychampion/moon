# 🌙 Moon App

A comprehensive Flutter-based business management and analytics application designed for modern enterprises. This multi-platform application provides a complete suite of tools for team management, analytics, messaging, and transaction tracking.

## ✨ Features

### 🏠 Dashboard
- Real-time business metrics and KPIs
- Quick access to key performance indicators
- Interactive charts and data visualization
- Recent activity overview

### 📊 Analytics
- Advanced data visualization with FL Chart
- Multiple analytics views (simple, updated, detailed)
- Performance tracking and reporting
- Customizable dashboards

### 👥 Team Management
- User role and permission management
- Team member profiles and details
- User table with advanced filtering
- Team collaboration tools

### 💬 Messaging System
- Real-time messaging interface
- Message history and threads
- Team communication tools

### ⚙️ Settings & Configuration
- User account management
- Privacy and security settings
- Application preferences
- Authentication management

### 🔐 Authentication
- Secure login system
- Password recovery functionality
- User session management

### 💰 Transaction Management
- Financial transaction tracking
- Transaction history and details
- Export and reporting capabilities

## 🛠️ Technology Stack

### Frontend Framework
- **Flutter 3.1+** - Cross-platform mobile and web development
- **Dart** - Programming language
- **Material Design** - UI/UX framework

### Key Dependencies
- **go_router** (v13.2.0) - Declarative routing and navigation
- **Provider** (v6.1.1) - State management
- **http** (v1.1.0) - HTTP client for API calls
- **fl_chart** (v0.64.0) - Beautiful charts and graphs
- **heroicons** (v0.9.0) - Modern icon library
- **intl** (v0.19.0) - Internationalization and localization
- **shared_preferences** (v2.2.2) - Local data persistence

### Development Tools
- **Flutter Lints** - Code quality and best practices
- **Flutter Test** - Unit and widget testing

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.1.0 or higher)
- Dart SDK (2.19.0 or higher)
- Android Studio (for Android development)
- Xcode (for iOS development)
- Visual Studio Code (recommended)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/bobychampion/moon.git
   cd moon
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   # For desktop (macOS/Windows/Linux)
   flutter run -d macos
   # or
   flutter run -d windows
   # or
   flutter run -d linux

   # For mobile
   flutter run -d android
   # or
   flutter run -d ios

   # For web
   flutter run -d chrome
   ```

## 📱 Platform Support

- ✅ **Android** - Mobile devices and tablets
- ✅ **iOS** - iPhone and iPad
- ✅ **Web** - Modern browsers (Chrome, Firefox, Safari, Edge)
- ✅ **macOS** - Desktop application
- ✅ **Windows** - Desktop application
- ✅ **Linux** - Desktop application

## 🏗️ Project Structure

```
lib/
├── core/
│   └── theme/          # Application theming and styling
├── screens/            # Application screens and pages
│   ├── auth/          # Authentication screens
│   ├── analytics.dart # Analytics and reporting
│   ├── dashboard.dart # Main dashboard
│   ├── messages.dart  # Messaging interface
│   ├── settings.dart  # Settings and configuration
│   ├── transactions.dart # Transaction management
│   └── users.dart     # User management
├── services/          # API services and data management
│   └── api_service.dart
├── widgets/           # Reusable UI components
│   ├── app_sidebar.dart
│   ├── main_layout.dart
│   └── notifications_dropdown.dart
└── main.dart         # Application entry point
```

## 🔧 Configuration

### Environment Setup
The application uses standard Flutter configuration. Update `pubspec.yaml` for dependencies and `analysis_options.yaml` for code analysis rules.

### API Configuration
API endpoints and configuration are managed in `lib/services/api_service.dart`.

## 🧪 Testing

Run the test suite:
```bash
flutter test
```

Run tests with coverage:
```bash
flutter test --coverage
```

## 📦 Building for Production

### Android APK
```bash
flutter build apk --release
```

### iOS Archive
```bash
flutter build ios --release
```

### Web Build
```bash
flutter build web --release
```

### Desktop Builds
```bash
# macOS
flutter build macos --release

# Windows
flutter build windows --release

# Linux
flutter build linux --release
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 Code Style

This project follows standard Dart and Flutter best practices:
- Uses `flutter_lints` for code quality
- Follows effective Dart guidelines
- Implements proper error handling
- Uses meaningful variable and function names

## 🔐 Security

- Secure API communication
- User authentication and authorization
- Data validation and sanitization
- Safe state management practices

## 📄 License

This project is private and not licensed for public use.

## 🆘 Support

For support and questions, please contact the development team.

---

**Built with ❤️ using Flutter**
