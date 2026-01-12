import 'dart:convert';

class ProfileModel {
  final int? id;
  final String? full_name;
  final String? profile_image;
  final String? phone;
  final String? email;

  ProfileModel({
    this.id,
    this.full_name,
    this.profile_image,
    this.phone,
    this.email,
  });

  ProfileModel copyWith({
    int? id,
    String? full_name,
    String? profile_image,
    String? phone,
    String? email,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      full_name: full_name ?? this.full_name,
      profile_image: profile_image ?? this.profile_image,
      phone: phone ?? this.phone,
      email: email ?? this.email,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'full_name': full_name,
      'profile_image': profile_image,
      'phone': phone,
      'email': email,
    };
  }

  factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel(
      id: map['id'] != null ? map['id'] as int : null,
      full_name: map['full_name'] != null ? map['full_name'] as String : null,
      profile_image:
          map['profile_image'] != null ? map['profile_image'] as String : null,
      phone: map['phone']?.toString(),
      email: map['email'] != null ? map['email'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProfileModel.fromJson(String source) =>
      ProfileModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ProfileModel(id: $id, full_name: $full_name, profile_image: $profile_image, phone: $phone, email: $email)';
  }

  @override
  bool operator ==(covariant ProfileModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.full_name == full_name &&
        other.profile_image == profile_image &&
        other.phone == phone &&
        other.email == email;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        full_name.hashCode ^
        profile_image.hashCode ^
        phone.hashCode ^
        email.hashCode;
  }
}