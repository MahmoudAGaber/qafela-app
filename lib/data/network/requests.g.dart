// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserRequest _$UserRequestFromJson(Map<String, dynamic> json) => UserRequest(
      username: json['username'] as String,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$UserRequestToJson(UserRequest instance) =>
    <String, dynamic>{
      'username': instance.username,
      'fullName': instance.fullName,
      'email': instance.email,
      'phone': instance.phone,
      'avatar': instance.avatar,
    };

AddBalanceRequest _$AddBalanceRequestFromJson(Map<String, dynamic> json) =>
    AddBalanceRequest(
      amount: (json['amount'] as num).toDouble(),
      note: json['note'] as String,
    );

Map<String, dynamic> _$AddBalanceRequestToJson(AddBalanceRequest instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'note': instance.note,
    };

DeductBalanceRequest _$DeductBalanceRequestFromJson(
        Map<String, dynamic> json) =>
    DeductBalanceRequest(
      amount: (json['amount'] as num).toDouble(),
      note: json['note'] as String,
    );

Map<String, dynamic> _$DeductBalanceRequestToJson(
        DeductBalanceRequest instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'note': instance.note,
    };

AddPointsRequest _$AddPointsRequestFromJson(Map<String, dynamic> json) =>
    AddPointsRequest(
      points: (json['points'] as num).toDouble(),
    );

Map<String, dynamic> _$AddPointsRequestToJson(AddPointsRequest instance) =>
    <String, dynamic>{
      'points': instance.points,
    };

DeductPointsRequest _$DeductPointsRequestFromJson(Map<String, dynamic> json) =>
    DeductPointsRequest(
      points: (json['points'] as num).toDouble(),
    );

Map<String, dynamic> _$DeductPointsRequestToJson(
        DeductPointsRequest instance) =>
    <String, dynamic>{
      'points': instance.points,
    };

PurchaseDropItemRequest _$PurchaseDropItemRequestFromJson(
        Map<String, dynamic> json) =>
    PurchaseDropItemRequest(
      itemId: json['itemId'] as String,
    );

Map<String, dynamic> _$PurchaseDropItemRequestToJson(
        PurchaseDropItemRequest instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
    };

ParticipateDropRequest _$ParticipateDropRequestFromJson(
        Map<String, dynamic> json) =>
    ParticipateDropRequest(
      itemId: json['itemId'] as String,
    );

Map<String, dynamic> _$ParticipateDropRequestToJson(
        ParticipateDropRequest instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
    };

TransactionRequest _$TransactionRequestFromJson(Map<String, dynamic> json) =>
    TransactionRequest(
      type: json['type'] as String,
      amount: (json['amount'] as num).toDouble(),
      item: json['item'] as String,
      method: json['method'] as String?,
    );

Map<String, dynamic> _$TransactionRequestToJson(TransactionRequest instance) =>
    <String, dynamic>{
      'type': instance.type,
      'amount': instance.amount,
      'item': instance.item,
      'method': instance.method,
    };

RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) =>
    RegisterRequest(
      username: json['username'] as String,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      countryCode: json['countryCode'] as String,
      phoneNumber: json['phoneNumber'] as String,
      password: json['password'] as String,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$RegisterRequestToJson(RegisterRequest instance) =>
    <String, dynamic>{
      'username': instance.username,
      'fullName': instance.fullName,
      'email': instance.email,
      'countryCode': instance.countryCode,
      'phoneNumber': instance.phoneNumber,
      'password': instance.password,
      'avatar': instance.avatar,
    };

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) => LoginRequest(
      usernameOrEmail: json['usernameOrEmail'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{
      'usernameOrEmail': instance.usernameOrEmail,
      'password': instance.password,
    };
