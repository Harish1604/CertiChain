# 🔐 CertiChain - Blockchain Certificate Verification App

A complete Flutter application for blockchain-based certificate verification using IPFS storage and smart contracts.

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.0+ installed
- Dart SDK 3.0+
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation
1. Clone or download this project
2. Navigate to project directory:
   ```bash
   cd certichain_flutter_project
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## 📱 Features
- ✅ Blockchain certificate storage and verification
- ✅ Modern Material Design 3 UI with dark/light themes
- ✅ Professional animations and transitions  
- ✅ State management with Provider pattern
- ✅ Local storage for certificates
- ✅ Mock blockchain integration
- 🚧 QR code scanning (placeholder)
- 🚧 IPFS file storage (placeholder)
- 🚧 Real blockchain integration (placeholder)

## 🏗️ Architecture
- **Pattern**: MVVM with Provider state management
- **Navigation**: GoRouter for type-safe routing
- **Storage**: SharedPreferences for local data
- **UI**: Material Design 3 with custom themes

## 📁 Project Structure
```
lib/
├── main.dart                 # App entry point
├── config/
│   ├── routes.dart          # Navigation setup
│   └── theme.dart           # Theme configuration  
├── models/
│   └── certificate_model.dart # Data models
├── providers/               # State management
│   ├── app_state_provider.dart
│   ├── certificate_provider.dart
│   ├── theme_provider.dart
│   └── user_provider.dart
├── screens/                 # App screens
│   ├── splash_screen.dart
│   └── home_screen.dart
├── services/                # Business logic
│   ├── blockchain_service.dart
│   └── storage_service.dart
└── utils/                   # Utilities
    ├── colors.dart
    └── constants.dart
```

## 🎯 Demo Features
This demo includes:
- **Splash Screen**: Animated loading with blockchain branding
- **Home Screen**: Dashboard with certificate statistics
- **Certificate Management**: Add/view certificates (mock data)
- **Theme Switching**: Dark/light mode toggle
- **Navigation**: Smooth routing between screens

## 🔧 Extend This Project
To add full functionality:
1. **Real Blockchain**: Replace mock services with actual Web3 integration
2. **IPFS Storage**: Add real decentralized file storage
3. **QR Scanner**: Implement camera-based QR code scanning
4. **Authentication**: Add user login/registration
5. **Certificate Upload**: Add file picker and validation
6. **Push Notifications**: Notify users of certificate updates

## 📄 License
MIT License - Use freely for your projects!

---
**CertiChain** - Secure, Verifiable, Decentralized 🔐
