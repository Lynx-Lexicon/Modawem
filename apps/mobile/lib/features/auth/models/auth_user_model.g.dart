// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthUserModel _$AuthUserModelFromJson(Map<String, dynamic> json) =>
    _AuthUserModel(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      passwordHash: json['password_hash'] as String,
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      role: $enumDecode(_$UserRoleEnumMap, json['role']),
      avatarUrl: json['avatar_url'] as String? ?? '',
      isVerified: json['is_verified'] as bool? ?? false,
    );

Map<String, dynamic> _$AuthUserModelToJson(_AuthUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'password_hash': instance.passwordHash,
      'email': instance.email,
      'phone': instance.phone,
      'role': _$UserRoleEnumMap[instance.role]!,
      'avatar_url': instance.avatarUrl,
      'is_verified': instance.isVerified,
    };

const _$UserRoleEnumMap = {
  UserRole.patient: 'patient',
  UserRole.prescriber: 'prescriber',
  UserRole.admin: 'admin',
  UserRole.caregiver: 'caregiver',
  UserRole.unknown: 'unknown',
};
