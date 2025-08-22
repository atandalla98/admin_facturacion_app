import 'package:json_annotation/json_annotation.dart';

part 'promotion.g.dart'; // Archivo generado automáticamente

@JsonSerializable()
class Promotion {
  final String id;
  final String name;
  final String description;
  final double discount;
  final List<String> products;
  final DateTime validFrom;
  final DateTime validTo;
  final bool isActive;
  final String type;
  final String imageUrl;

  Promotion({
    required this.id,
    required this.name,
    required this.description,
    required this.discount,
    required this.products,
    required this.validFrom,
    required this.validTo,
    required this.isActive,
    required this.type,
    required this.imageUrl,
  });

  // Métodos generados automáticamente por json_serializable
  factory Promotion.fromJson(Map<String, dynamic> json) =>
      _$PromotionFromJson(json);

  Map<String, dynamic> toJson() => _$PromotionToJson(this);
}

extension PromotionCopyWith on Promotion {
  Promotion copyWith({
    String? id,
    String? name,
    String? description,
    double? discount,
    List<String>? products,
    DateTime? validFrom,
    DateTime? validTo,
    bool? isActive,
    String? type,
    String? imageUrl,
  }) {
    return Promotion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      discount: discount ?? this.discount,
      products: products ?? this.products,
      validFrom: validFrom ?? this.validFrom,
      validTo: validTo ?? this.validTo,
      isActive: isActive ?? this.isActive,
      type: type ?? this.type,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
