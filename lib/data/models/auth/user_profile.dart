// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:spotify/domain/entities/auth/user.dart';

class UserProfile {
  String? name;
  String? email;
  String? profileImageUrl;
  UserProfile({this.name, this.email, this.profileImageUrl});

  User toEntity(String? id) {
    return User(name, email, profileImageUrl);
  }

  UserProfile copyWith({String? name, String? email, String? profileImageUrl}) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'profileImageUrl': profileImageUrl,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      name: map['name'] != null ? map['name'] as String : null,
      email: map['email'] != null ? map['email'] as String : null,
      profileImageUrl: map['profileImageUrl'] != null
          ? map['profileImageUrl'] as String
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserProfile.fromJson(String source) =>
      UserProfile.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'UserProfile(name: $name, email: $email, profileImageUrl: $profileImageUrl)';

  @override
  bool operator ==(covariant UserProfile other) {
    if (identical(this, other)) return true;

    return other.name == name &&
        other.email == email &&
        other.profileImageUrl == profileImageUrl;
  }

  @override
  int get hashCode => name.hashCode ^ email.hashCode ^ profileImageUrl.hashCode;
}
