# Authentication Implementation Summary

## Overview
Complete authentication implementation for signup and login following the app's clean architecture pattern.

## Architecture Layers

### 1. Data Layer

#### Request Models (`lib/data/network/requests.dart`)
- **RegisterRequest**: Contains username, fullName, email, countryCode, phoneNumber, password, avatar (optional)
- **LoginRequest**: Contains usernameOrEmail and password

#### Response Models (`lib/data/response/responses.dart`)
- **BaseResponse**: Updated to match backend structure (message, status: string, code: int)
- **AuthTokensResponse**: access and refresh tokens
- **UserResponseDto**: Matches backend UserResponseDto structure
- **AuthDataResponse**: Contains user and tokens
- **AuthResponse**: Extends BaseResponse with AuthDataResponse

#### Remote Data Source
- **Interface** (`lib/data/datasource/remote_data_source.dart`): Added `register()` and `login()` methods
- **Implementation** (`lib/data/datasource/remote_data_source_impl.dart`):
  - `register()`: Handles multipart/form-data for avatar upload
  - `login()`: Sends JSON request

#### Repository Implementation (`lib/data/repository/repository_impl.dart`)
- `register()`: Calls remote data source, saves tokens and user
- `login()`: Calls remote data source, saves tokens and user

#### Mapper (`lib/data/mapper/mapper.dart`)
- `authResponseToDomain()`: Converts AuthResponse to UserM domain model

### 2. Domain Layer

#### Models (`lib/domain/models/model.dart`)
- **UserM**: Updated to include:
  - `id`: Changed from int to String
  - `fullName`, `countryCode`, `phoneNumber`, `avatarUrl`: New fields
  - Maintains backward compatibility with `phone` and `avatar`

#### Repository Interface (`lib/domain/repository/repository.dart`)
- Added `register(RegisterRequest)` and `login(LoginRequest)` methods

#### Use Cases (`lib/domain/usecases/auth_usecase.dart`)
- **RegisterUseCase**: Executes registration
- **LoginUseCase**: Executes login

### 3. Presentation Layer

#### ViewModel (`lib/presentation/auth/viewModel/`)
- **auth_event.dart**: Register, Login, Logout events
- **auth_state.dart**: Initial, Loading, Authenticated, Unauthenticated, Error states
- **auth_bloc.dart**: Handles authentication events and state management

#### Views
- **register_view.dart**:
  - Added password field
  - Connected to AuthBloc
  - Handles avatar upload (file or asset)
  - Shows loading state
  - Navigates to main screen on success
  
- **login_view.dart**:
  - Connected to AuthBloc
  - Shows loading state
  - Navigates to main screen on success

### 4. Dependency Injection (`lib/app/di.dart`)
- Registered `RegisterUseCase` and `LoginUseCase`
- Registered `AuthBloc`

### 5. App Preferences (`lib/app/app_prefs.dart`)
- Added `setRefreshToken()` and `getRefreshToken()` methods

### 6. API Configuration (`lib/app/app_const.dart`)
- Added `baseApiUrl`: `http://localhost:4000/api`
- Added `register`: `/api/users/register`
- Added `login`: `/api/users/login`
- Added `userMe`: `/api/users/me`

## API Endpoints

### Register
- **URL**: `POST /api/users/register`
- **Content-Type**: `multipart/form-data`
- **Fields**:
  - `username` (required)
  - `fullName` (required)
  - `email` (required)
  - `countryCode` (required)
  - `phoneNumber` (required)
  - `password` (required)
  - `avatar` (optional, file)

### Login
- **URL**: `POST /api/users/login`
- **Content-Type**: `application/json`
- **Body**:
  ```json
  {
    "usernameOrEmail": "user@example.com",
    "password": "password123"
  }
  ```

## Response Format

Both endpoints return:
```json
{
  "message": "User registered successfully",
  "data": {
    "user": {
      "_id": "...",
      "username": "...",
      "fullName": "...",
      "email": "...",
      "countryCode": "...",
      "phoneNumber": "...",
      "avatarUrl": "...",
      "points": 1000,
      "wallet": {
        "dinar": 1000,
        "usdMinor": 0,
        "txCount": 0
      },
      "level": 1,
      "xp": 0,
      "xpToNext": 100,
      "profile": { ... },
      "stats": { ... }
    },
    "tokens": {
      "access": "...",
      "refresh": "..."
    }
  },
  "status": "success",
  "code": 201
}
```

## Flow

### Registration Flow
1. User fills form (username, fullName, email, countryCode, phoneNumber, password, optional avatar)
2. User taps "إنشاء الحساب"
3. `AuthBloc` receives `Register` event
4. `RegisterUseCase` executes
5. `RepositoryImpl.register()` called
6. `RemoteDataSourceImpl.register()` sends multipart/form-data request
7. Backend processes and returns `AuthResponse`
8. Tokens saved to `AppPrefs`
9. User data saved to local storage
10. `AuthBloc` emits `Authenticated` state
11. UI navigates to main screen

### Login Flow
1. User enters username/email and password
2. User taps "تسجيل الدخول"
3. `AuthBloc` receives `Login` event
4. `LoginUseCase` executes
5. `RepositoryImpl.login()` called
6. `RemoteDataSourceImpl.login()` sends JSON request
7. Backend validates and returns `AuthResponse`
8. Tokens saved to `AppPrefs`
9. User data saved to local storage
10. `AuthBloc` emits `Authenticated` state
11. UI navigates to main screen

## Next Steps

1. **Run code generation**:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

2. **Update backend URL** in `app_const.dart`:
   - Change `baseApiUrl` to your production backend URL

3. **Test the implementation**:
   - Test registration with all fields
   - Test login with username
   - Test login with email
   - Test error handling

4. **Optional improvements**:
   - Add form validation feedback
   - Add password strength indicator
   - Add "Remember me" functionality
   - Add biometric authentication

## Files Created/Modified

### Created
- `lib/domain/usecases/auth_usecase.dart`
- `lib/presentation/auth/viewModel/auth_event.dart`
- `lib/presentation/auth/viewModel/auth_state.dart`
- `lib/presentation/auth/viewModel/auth_bloc.dart`

### Modified
- `lib/data/network/requests.dart` - Added RegisterRequest, LoginRequest
- `lib/data/response/responses.dart` - Added AuthResponse, AuthTokensResponse, UserResponseDto, AuthDataResponse
- `lib/data/datasource/remote_data_source.dart` - Added register, login methods
- `lib/data/datasource/remote_data_source_impl.dart` - Implemented register, login
- `lib/domain/repository/repository.dart` - Added register, login methods
- `lib/data/repository/repository_impl.dart` - Implemented register, login
- `lib/data/mapper/mapper.dart` - Added authResponseToDomain mapper
- `lib/domain/models/model.dart` - Updated UserM with new fields
- `lib/presentation/auth/views/register_view.dart` - Added password field, connected to AuthBloc
- `lib/presentation/auth/views/login_view.dart` - Connected to AuthBloc
- `lib/app/di.dart` - Registered auth use cases and bloc
- `lib/app/app_prefs.dart` - Added refresh token methods
- `lib/app/app_const.dart` - Added auth endpoints
- `lib/data/network/dio_factory.dart` - Updated base URL

## Notes

- The backend URL is currently set to `http://localhost:4000/api`. Update this for production.
- Avatar upload supports both file selection and asset selection.
- Tokens are automatically saved and will be included in subsequent API requests via `AuthInterceptor`.
- Error messages are displayed via SnackBar.
- Loading states are handled automatically by the BLoC.



