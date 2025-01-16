// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_rol.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RolDataModel _$RolDataModelFromJson(Map<String, dynamic> json) => RolDataModel(
      uid: json['uid'] as String,
      nombreRol: json['nombreRol'] as String,
      isEnabled: json['isEnabled'] as bool,
      timestamp: TimestampConverter.fromJson(json['timestamp'] as Timestamp?),
    );

Map<String, dynamic> _$RolDataModelToJson(RolDataModel instance) =>
    <String, dynamic>{
      'nombreRol': instance.nombreRol,
      'isEnabled': instance.isEnabled,
      'timestamp': TimestampConverter.toJson(instance.timestamp),
    };
