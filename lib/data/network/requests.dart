import 'package:json_annotation/json_annotation.dart';

part 'requests.g.dart';

@JsonSerializable()
class UserRequest {
  final String username;
  final String fullName;
  final String email;
  final String? phone;
  final String? avatar; // File path for local file, or URL for remote

  const UserRequest({
    required this.username,
    required this.fullName,
    required this.email,
    this.phone,
    this.avatar,
  });

  factory UserRequest.fromJson(Map<String, dynamic> json) => _$UserRequestFromJson(json);
  Map<String, dynamic> toJson() => _$UserRequestToJson(this);
}

@JsonSerializable()
class AddBalanceRequest {
  final double amount;
  final String note;

  const AddBalanceRequest({
    required this.amount,
    required this.note,
  });

  factory AddBalanceRequest.fromJson(Map<String, dynamic> json) => _$AddBalanceRequestFromJson(json);
  Map<String, dynamic> toJson() => _$AddBalanceRequestToJson(this);
}

@JsonSerializable()
class DeductBalanceRequest {
  final double amount;
  final String note;

  const DeductBalanceRequest({
    required this.amount,
    required this.note,
  });

  factory DeductBalanceRequest.fromJson(Map<String, dynamic> json) => _$DeductBalanceRequestFromJson(json);
  Map<String, dynamic> toJson() => _$DeductBalanceRequestToJson(this);
}

@JsonSerializable()
class AddPointsRequest {
  final double points;

  const AddPointsRequest({
    required this.points,
  });

  factory AddPointsRequest.fromJson(Map<String, dynamic> json) => _$AddPointsRequestFromJson(json);
  Map<String, dynamic> toJson() => _$AddPointsRequestToJson(this);
}

@JsonSerializable()
class DeductPointsRequest {
  final double points;

  const DeductPointsRequest({
    required this.points,
  });

  factory DeductPointsRequest.fromJson(Map<String, dynamic> json) => _$DeductPointsRequestFromJson(json);
  Map<String, dynamic> toJson() => _$DeductPointsRequestToJson(this);
}

@JsonSerializable()
class PurchaseDropItemRequest {
  final String itemId;

  const PurchaseDropItemRequest({
    required this.itemId,
  });

  factory PurchaseDropItemRequest.fromJson(Map<String, dynamic> json) => _$PurchaseDropItemRequestFromJson(json);
  Map<String, dynamic> toJson() => _$PurchaseDropItemRequestToJson(this);
}

class DropBuyRequest {
  final String itemId;
  final int qty;

  const DropBuyRequest({
    required this.itemId,
    this.qty = 1,
  });

  Map<String, dynamic> toJson() {
    return {
      'itemId': itemId,
      'qty': qty,
    };
  }
}

class BarterPairRequest {
  final String item1Key;
  final String item2Key;

  const BarterPairRequest({
    required this.item1Key,
    required this.item2Key,
  });

  Map<String, dynamic> toJson() {
    return {
      'item1Key': item1Key,
      'item2Key': item2Key,
    };
  }
}

class BarterUseRequest {
  final String key;

  const BarterUseRequest({required this.key});

  Map<String, dynamic> toJson() {
    return {
      'key': key,
    };
  }
}

@JsonSerializable()
class ParticipateDropRequest {
  final String itemId;

  const ParticipateDropRequest({
    required this.itemId,
  });

  factory ParticipateDropRequest.fromJson(Map<String, dynamic> json) => _$ParticipateDropRequestFromJson(json);
  Map<String, dynamic> toJson() => _$ParticipateDropRequestToJson(this);
}

@JsonSerializable()
class TransactionRequest {
  final String type;
  final double amount;
  final String item;
  final String? method;

  const TransactionRequest({
    required this.type,
    required this.amount,
    required this.item,
    this.method,
  });

  factory TransactionRequest.fromJson(Map<String, dynamic> json) => _$TransactionRequestFromJson(json);
  Map<String, dynamic> toJson() => _$TransactionRequestToJson(this);
}

@JsonSerializable()
class RegisterRequest {
  final String username;
  final String fullName;
  final String email;
  final String countryCode;
  final String phoneNumber;
  final String password;
  final String? avatar;

  const RegisterRequest({
    required this.username,
    required this.fullName,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    required this.password,
    this.avatar,
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) => _$RegisterRequestFromJson(json);
  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}

@JsonSerializable()
class LoginRequest {
  final String usernameOrEmail;
  final String password;

  const LoginRequest({
    required this.usernameOrEmail,
    required this.password,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);
  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}
