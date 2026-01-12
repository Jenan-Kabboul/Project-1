// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SignUpModel {
  final String full_name;
  final String email;
  final String phone;
  final String password;
  final String password_confirmation;
  SignUpModel({
    required this.full_name,
    required this.email,
    required this.phone,
    required this.password,
    required this.password_confirmation,
  });

  SignUpModel copyWith({
    String? full_name,
    String? email,
    String? phone,
    String? password,
    String? password_confirmation,
  }) {
    return SignUpModel(
      full_name: full_name ?? this.full_name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      password_confirmation:
          password_confirmation ?? this.password_confirmation,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'full_name': full_name,
      'email': email,
      'phone': phone,
      'password': password,
      'password_confirmation': password_confirmation,
    };
  }

  factory SignUpModel.fromMap(Map<String, dynamic> map) {
    return SignUpModel(
      full_name: map['full_name'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String,
      password: map['password'] as String,
      password_confirmation: map['password_confirmation'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory SignUpModel.fromJson(String source) =>
      SignUpModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SignUpModel(full_name: $full_name, email: $email, phone: $phone, password: $password, password_confirmation: $password_confirmation)';
  }

  @override
  bool operator ==(covariant SignUpModel other) {
    if (identical(this, other)) return true;

    return other.full_name == full_name &&
        other.email == email &&
        other.phone == phone &&
        other.password == password &&
        other.password_confirmation == password_confirmation;
  }

  @override
  int get hashCode {
    return full_name.hashCode ^
        email.hashCode ^
        phone.hashCode ^
        password.hashCode ^
        password_confirmation.hashCode;
  }
}
