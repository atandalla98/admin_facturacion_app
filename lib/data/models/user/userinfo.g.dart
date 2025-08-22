// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'userinfo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserInfoDataModel _$UserInfoDataModelFromJson(Map<String, dynamic> json) =>
    UserInfoDataModel(
      uid: json['uid'] as String,
      displayName: json['displayName'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
      celular: json['celular'] as String?,
      cedulaRuc: json['cedulaRuc'] as String?,
      photoUrl: json['photoUrl'] as String?,
      coverImageUrl: json['coverImageUrl'] as String?,
      bio: json['bio'] as String?,
      deviceTokens: (json['deviceTokens'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      idRol: json['idRol'] as String?,
      isActivated: json['isActivated'] as bool?,
    );

Map<String, dynamic> _$UserInfoDataModelToJson(UserInfoDataModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'displayName': instance.displayName,
      'email': instance.email,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'photoUrl': instance.photoUrl,
      'coverImageUrl': instance.coverImageUrl,
      'bio': instance.bio,
      'celular': instance.celular,
      'cedulaRuc': instance.cedulaRuc,
      'deviceTokens': instance.deviceTokens,
      'idRol': instance.idRol,
      'isActivated': instance.isActivated,
    };
