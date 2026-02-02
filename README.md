# Qafela - Flutter Game Management App

A comprehensive Flutter application for game management and points system, built with Clean Architecture principles and modern Flutter best practices.

## 📱 Overview

Qafela is a game management mobile application that provides a platform for users to participate in drop sessions, manage their wallet and points, compete in leaderboards, and track their progress. The app features both traditional and Clean Architecture implementations for seamless development and maintenance.

### Key Features

- **Game Features**:
  - Drop sessions with countdown timers
  - Points and wallet management
  - Leaderboard with rankings
  - User profile management
  - Transaction history
  - Real-time updates

- **Technical Features**:
  - Clean Architecture implementation
  - Traditional and modern UI approaches
  - Responsive design with ScreenUtil
  - State management with BLoC and Provider
  - Modern navigation with go_router
  - Toast notifications and animations

## 🏗️ Architecture

This project follows **Clean Architecture** principles with a clear separation of concerns:

```
lib/
├── app/                    # Application layer (DI, constants, navigation, routes)
│   ├── app_const.dart      # App constants and configuration
│   ├── di.dart             # Dependency injection setup
│   ├── navigation/         # Navigation helper utilities
│   └── routes/             # Route definitions and app router
├── data/                   # Data layer (API, local storage, repositories)
│   ├── datasource/         # Data source interfaces and implementations
│   ├── mapper/             # Data transformation utilities
│   ├── network/            # Network configuration and API management
│   ├── repository/         # Repository implementations
│   └── services/           # Data services (network info, etc.)
├── domain/                 # Domain layer (models, use cases, repository interfaces)
│   ├── models/             # Business entities and data models
│   ├── repository/         # Repository interfaces
│   └── usecases/           # Business logic and use cases
├── presentation/           # Presentation layer (UI, BLoC, widgets)
│   ├── common/             # Shared UI components
│   ├── drop/               # Drop session feature
│   ├── home/               # Home screen feature
│   ├── leaderboard/        # Leaderboard feature
│   ├── profile/            # Profile management feature
│   ├── resources/          # UI resources (colors, fonts, styles)
│   └── wallet/             # Wallet management feature
├── translation/            # Internationalization
└── widgets/                # Legacy widgets (for backward compatibility)
```

### Architecture Layers

#### 1. **Domain Layer** (`lib/domain/`)
- **Models**: Business entities and data models
- **Use Cases**: Business logic and application-specific rules
- **Repository Interfaces**: Contracts for data access

#### 2. **Data Layer** (`lib/data/`)
- **Data Sources**: Remote (API) and local (cache) data sources
- **Repository Implementation**: Concrete implementation of domain interfaces
- **Network**: HTTP client configuration, error handling, and API management
- **Mappers**: Data transformation between layers

#### 3. **Presentation Layer** (`lib/presentation/`)
- **BLoC Pattern**: State management using flutter_bloc
- **Views**: UI screens and pages
- **ViewModels**: Business logic for UI
- **Widgets**: Reusable UI components
- **Resources**: Colors, fonts, styles, and assets management

#### 4. **Application Layer** (`lib/app/`)
- **Dependency Injection**: Service locator pattern
- **App Configuration**: Constants, preferences, and app-wide settings
- **Services**: Cross-cutting concerns (location, notifications, etc.)

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- Android Studio / VS Code
- iOS development tools (for iOS builds)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd qafela-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter packages pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the application**
   ```bash
   flutter run
   ```

## 🎯 Dual Architecture Approach

This project implements both **Traditional** and **Clean Architecture** approaches, allowing you to:

### Traditional Approach
- **Provider-based state management**
- **Navigator.pushNamed routing**
- **Direct API calls**
- **Simple widget structure**
- **Legacy compatibility**

### Clean Architecture Approach
- **BLoC pattern state management**
- **go_router navigation**
- **Repository pattern data access**
- **Use case business logic**
- **Dependency injection**
- **Modern Flutter practices**

### Switching Between Approaches
1. **Start the app**: Traditional screens load by default
2. **Access Clean Architecture**: Tap the "Clean Architecture" button on home screen
3. **Choose screens**: Select between traditional or modern implementations
4. **Seamless navigation**: Switch between approaches freely

### Benefits
- **Gradual migration**: Move from traditional to Clean Architecture
- **Learning opportunity**: Compare both approaches side-by-side
- **Backward compatibility**: Maintain existing functionality
- **Modern features**: Access Clean Architecture benefits when needed

## 📁 Project Structure Deep Dive

### Domain Layer Structure

```
lib/domain/
├── models/
│   ├── model.dart              # All domain models (UserM, WalletM, etc.)
│   ├── model.freezed.dart      # Generated freezed code
│   └── model.g.dart            # Generated JSON serialization
├── repository/
│   └── repository.dart         # Repository interfaces
└── usecases/
    ├── BaseUsecase.dart        # Base use case class
    ├── get_drop_items_usecase.dart
    ├── get_leaderboard_usecase.dart
    ├── get_wallet_usecase.dart
    └── ...                     # Other use cases
```

**Key Patterns:**
- **Use Cases**: Encapsulate business logic and are testable
- **Models**: Pure Dart classes representing business entities
- **Repository Interfaces**: Define contracts for data access

### Data Layer Structure

```
lib/data/
├── datasource/
│   ├── local_data_source.dart      # Local data interface
│   ├── local_data_source_impl.dart # Local data implementation
│   ├── remote_data_source.dart     # Remote data interface
│   └── remote_data_source_impl.dart # API implementation
├── mapper/
│   └── mapper.dart                 # Data transformation utilities
├── network/
│   ├── app_api.dart               # API endpoints
│   ├── dio_factory.dart           # HTTP client configuration
│   ├── error_handler.dart         # Error handling logic
│   ├── requests.dart              # API request models
│   ├── requests.g.dart            # Generated request code
│   ├── responses.dart             # API response models
│   └── responses.g.dart           # Generated response code
├── repository/
│   └── repository_impl.dart      # Repository implementation
└── services/
    └── network_info.dart          # Network connectivity service
```

**Key Patterns:**
- **Repository Pattern**: Abstracts data access
- **Data Sources**: Separate local and remote data handling
- **Error Handling**: Centralized error processing
- **Network Layer**: Configurable HTTP client with interceptors

### Presentation Layer Structure

```
lib/presentation/
├── common/                       # Shared components
│   ├── components.dart           # Common widgets (NavCard, PrimaryButton, etc.)
│   ├── primarys.dart            # Primary UI components
│   ├── shimmers.dart            # Loading shimmer effects
│   └── cached_network_image_widget.dart # Image loading widget
├── drop/                        # Drop session feature
│   ├── viewModel/               # BLoC for drop sessions
│   │   ├── drop_bloc.dart
│   │   ├── drop_event.dart
│   │   └── drop_state.dart
│   └── views/                   # Drop session UI
│       └── drop_view.dart
├── home/                        # Home screen feature
│   ├── viewModel/               # BLoC for home screen
│   │   ├── home_bloc.dart
│   │   ├── home_event.dart
│   │   └── home_state.dart
│   └── views/                   # Home screen UI
│       └── home_view.dart
├── leaderboard/                 # Leaderboard feature
│   ├── viewModel/               # BLoC for leaderboard
│   │   ├── leaderboard_bloc.dart
│   │   ├── leaderboard_event.dart
│   │   └── leaderboard_state.dart
│   └── views/                   # Leaderboard UI
│       └── leaderboard_view.dart
├── profile/                     # Profile management feature
│   ├── viewModel/               # BLoC for profile
│   │   ├── profile_bloc.dart
│   │   ├── profile_event.dart
│   │   └── profile_state.dart
│   └── views/                   # Profile UI
│       └── profile_view.dart
├── resources/                   # UI resources
│   ├── color_manager.dart       # Color definitions
│   ├── font_manager.dart        # Font configurations
│   ├── style_manager.dart       # Text styles
│   ├── values_manager.dart      # Size constants
│   ├── assets_manager.dart      # Asset management
│   ├── constants_manager.dart   # App constants
│   ├── theme_manager.dart       # Theme management
│   └── extenstions.dart         # UI extensions
└── wallet/                      # Wallet management feature
    ├── viewModel/               # BLoC for wallet
    │   ├── wallet_bloc.dart
    │   ├── wallet_event.dart
    │   └── wallet_state.dart
    └── views/                   # Wallet UI
        └── wallet_view.dart
```

**Key Patterns:**
- **BLoC Pattern**: State management with events and states
- **Feature-based Organization**: Each feature has its own folder
- **Reusable Components**: Common widgets in shared folders
- **Resource Management**: Centralized UI resources

### App Layer Structure

```
lib/app/
├── app_const.dart              # App constants and configuration
├── di.dart                     # Dependency injection setup
├── navigation/                 # Navigation utilities
│   └── navigation_helper.dart  # Navigation helper methods
└── routes/                     # Route definitions
    └── app_router.dart         # GoRouter configuration
```

**Key Patterns:**
- **Dependency Injection**: Service locator pattern with GetIt
- **Navigation Management**: Centralized routing with go_router
- **Configuration**: App-wide constants and settings
- **Service Location**: Easy access to dependencies throughout the app

## 🔧 Key Technologies & Patterns

### State Management
- **flutter_bloc**: BLoC pattern for state management
- **provider**: Provider pattern for legacy screens
- **freezed**: Code generation for immutable classes
- **json_annotation**: JSON serialization

### Architecture Patterns
- **Clean Architecture**: Separation of concerns
- **Repository Pattern**: Data access abstraction
- **Use Case Pattern**: Business logic encapsulation
- **Dependency Injection**: Service locator pattern with GetIt

### UI/UX
- **Material Design**: Google's design system
- **Responsive Design**: Adaptive layouts with flutter_screenutil
- **Internationalization**: Multi-language support with easy_localization
- **Custom Components**: Reusable UI elements
- **Toast Notifications**: User feedback with cherry_toast
- **Loading Animations**: Enhanced UX with loading_animation_widget
- **Shimmer Effects**: Loading states with shimmer package

### Navigation
- **go_router**: Modern declarative routing
- **Navigation Helper**: Centralized navigation management
- **Deep Linking**: URL-based navigation support

### Networking
- **Dio**: HTTP client with interceptors
- **Error Handling**: Centralized error management
- **Network Info**: Connectivity monitoring
- **Caching**: Network response caching

### Data Management
- **SharedPreferences**: Local data storage
- **Caching**: Network response caching
- **Image Handling**: Network image loading with cached_network_image
- **Image Picker**: Camera and gallery integration

## 🛠️ Development Guidelines

### Adding New Features

1. **Create Domain Layer**
   ```dart
   // lib/domain/usecases/new_feature_usecase.dart
   class NewFeatureUseCase extends BaseUsecase<NewFeatureRequest, NewFeatureModel> {
     @override
     Future<Either<Failture, NewFeatureModel>> execute(NewFeatureRequest request) async {
       // Business logic here
     }
   }
   ```

2. **Implement Data Layer**
   ```dart
   // lib/data/datasource/remote_data_source_impl.dart
   @override
   Future<NewFeatureResponse> newFeature(NewFeatureRequest request) async {
     // API implementation
   }
   ```

3. **Create Presentation Layer**
   ```dart
   // lib/presentation/feature/viewModel/feature_bloc.dart
   class FeatureBloc extends Bloc<FeatureEvent, FeatureState> {
     // BLoC implementation
   }
   ```

### Code Generation

Run code generation after making changes to models or BLoCs:

```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### Adding New API Endpoints

1. **Define Request/Response Models**
   ```dart
   @JsonSerializable()
   class NewRequest {
     final String field;
     const NewRequest({required this.field});
     factory NewRequest.fromJson(Map<String, dynamic> json) => _$NewRequestFromJson(json);
     Map<String, dynamic> toJson() => _$NewRequestToJson(this);
   }
   ```

2. **Add to API Interface**
   ```dart
   // lib/data/network/app_api.dart
   Future<NewResponse> newEndpoint(NewRequest request);
   ```

3. **Implement in Data Source**
   ```dart
   // lib/data/datasource/remote_data_source_impl.dart
   @override
   Future<NewResponse> newEndpoint(NewRequest request) async {
     final response = await _dio.post('/new-endpoint', data: request.toJson());
     return NewResponse.fromJson(response.data);
   }
   ```

## 🌐 Internationalization

The app supports multiple languages through the `easy_localization` package:

```
assets/translation/
├── en.json          # English translations
└── ar.json          # Arabic translations
```

### Adding New Translations

1. **Add keys to JSON files**
   ```json
   {
     "new_key": "New Value",
     "new_key_ar": "قيمة جديدة"
   }
   ```

2. **Use in code**
   ```dart
   Text(LocaleKeys.new_key.tr())
   ```

## 📱 Platform-Specific Features

### iOS Configuration
- **App Icons**: Multiple sizes for different devices
- **Info.plist**: App Transport Security settings
- **Launch Screen**: Custom launch screen

### Android Configuration
- **App Icons**: Adaptive and legacy icons
- **Permissions**: Location, internet, camera
- **Gradle**: NDK version configuration

## 🧪 Testing

### Running Tests
```bash
flutter test
```

### Test Structure
- **Unit Tests**: Domain layer logic
- **Widget Tests**: UI component testing
- **Integration Tests**: End-to-end testing

## 🚀 Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 📦 Dependencies

### Core Dependencies
- `flutter_bloc`: State management
- `provider`: Legacy state management
- `dio`: HTTP client
- `freezed`: Code generation
- `json_annotation`: JSON serialization
- `easy_localization`: Internationalization
- `shared_preferences`: Local storage
- `get_it`: Dependency injection

### UI Dependencies
- `flutter_screenutil`: Responsive design
- `go_router`: Modern navigation
- `cherry_toast`: Toast notifications
- `flutter_svg`: SVG support
- `shimmer`: Loading shimmer effects
- `loading_animation_widget`: Loading animations
- `cached_network_image`: Image caching
- `image_picker`: Image selection
- `google_maps_flutter`: Maps integration
- `google_fonts`: Custom fonts

### Utilities
- `uuid`: Unique identifier generation
- `connectivity_plus`: Network connectivity
- `dartz`: Functional programming utilities
- `equatable`: Value equality

## 🔧 Configuration

### Environment Setup
1. **API Configuration**: Update base URLs in `lib/data/network/dio_factory.dart`
2. **Google Maps**: Add API keys in platform-specific files
3. **Push Notifications**: Configure Firebase for notifications

### Build Configuration
- **Android**: Update `android/app/build.gradle.kts`
- **iOS**: Update `ios/Runner/Info.plist`

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Follow the established architecture patterns
4. Add tests for new features
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Check the documentation in each layer's README files
- Review the existing code patterns for guidance

---

**Note**: This project serves as a comprehensive template for Flutter applications following Clean Architecture principles. Use it as a reference for structuring your own Flutter projects.