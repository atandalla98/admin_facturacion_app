// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promotion.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Promotion _$PromotionFromJson(Map<String, dynamic> json) => Promotion(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      discount: (json['discount'] as num).toDouble(),
      products:
          (json['products'] as List<dynamic>).map((e) => e as String).toList(),
      validFrom: DateTime.parse(json['validFrom'] as String),
      validTo: DateTime.parse(json['validTo'] as String),
      isActive: json['isActive'] as bool,
      type: json['type'] as String,
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$PromotionToJson(Promotion instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'discount': instance.discount,
      'products': instance.products,
      'validFrom': instance.validFrom.toIso8601String(),
      'validTo': instance.validTo.toIso8601String(),
      'isActive': instance.isActive,
      'type': instance.type,
      'imageUrl': instance.imageUrl,
    };
