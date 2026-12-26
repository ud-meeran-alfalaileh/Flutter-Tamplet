import 'package:equatable/equatable.dart';

class LoginResponseModel extends Equatable {
  final String token;
  final String tokenType;
  final DateTime expiresAt;
  final bool isNew;
  final CustomerModel customer;

  const LoginResponseModel({
    required this.token,
    required this.tokenType,
    required this.expiresAt,
    required this.isNew,
    required this.customer,
  });

  /// Pass the object inside "data".
  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      token: json['token'] as String,
      tokenType: json['token_type'] as String,
      expiresAt: DateTime.parse(json['expires_at'] as String),
      isNew: json['is_new'] as bool,
      customer: CustomerModel.fromJson(json['customer'] as Map<String, dynamic>),
    );
  }

  @override
  List<Object?> get props => [token, tokenType, expiresAt, isNew, customer];
}

class CustomerModel extends Equatable {
  final int id;
  final String? name;
  final String? phone;
  final String? email;
  final bool isGuest;
  final List<dynamic> providers;

  const CustomerModel({
    required this.id,
    this.name,
    this.phone,
    this.email,
    required this.isGuest,
    this.providers = const [],
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id'] as int,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      isGuest: json['is_guest'] as bool,
      providers: json['providers'] as List<dynamic>? ?? const [],
    );
  }

  @override
  List<Object?> get props => [id, name, phone, email, isGuest, providers];
}