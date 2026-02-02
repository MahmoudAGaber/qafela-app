enum RequestState {
  loading,
  loaded,
  error,
}

enum UserType {
  carOwner,
  admin,
  workshopOwner,
}

enum PaymentMethod {
  cash,
  card,
  bankTransfer,
  wallet,
}

enum OrderStatus {
  pending,
  confirmed,
  processing,
  shipped,
  delivered,
  cancelled,
  returned,
}

enum NotificationType {
  order,
  message,
  system,
  promotion,
}

enum Language {
  english,
  arabic,
}

enum ThemeMode {
  light,
  dark,
  system,
} 