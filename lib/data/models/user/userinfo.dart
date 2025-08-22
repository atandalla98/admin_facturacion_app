import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

part 'userinfo.g.dart';

@JsonSerializable()
class UserInfoDataModel {
  const UserInfoDataModel({
    required this.uid,
    this.displayName,
    this.firstName,
    this.lastName,
    this.email,
    this.celular,
    this.cedulaRuc,
    this.photoUrl,
    this.coverImageUrl,
    this.bio,
    this.deviceTokens,
    this.idRol,
    // this.idPuntoEmision,
    this.isActivated

  });

  final String uid;
  final String? displayName;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? photoUrl;
  final String? coverImageUrl;
  final String? bio;
  final String? celular;
  final String? cedulaRuc;
  final List<String>? deviceTokens;
  final String? idRol;
  // final String? idPuntoEmision;
  final bool? isActivated;

   factory UserInfoDataModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return UserInfoDataModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  factory UserInfoDataModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoDataModelToJson(this);

   // Implementación de copyWith
  UserInfoDataModel copyWith({
    String? uid,
    String? displayName,
    String? email,
    String? firstName,
    String? lastName,
    String? photoUrl,
    String? coverImageUrl,
    String? bio,
    String? celular,
    String? cedulaRuc,
    List<String>? deviceTokens,
    String? idRol,
    String? idPuntoEmision,
    bool? isActivated,
  }) {
    return UserInfoDataModel(
      uid: uid ?? this.uid,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      photoUrl: photoUrl ?? this.photoUrl,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      bio: bio ?? this.bio,
      celular: celular ?? this.celular,
      cedulaRuc: cedulaRuc ?? this.cedulaRuc,
      deviceTokens: deviceTokens ?? this.deviceTokens,
      idRol: idRol ?? this.idRol,
      // idPuntoEmision: idPuntoEmision ?? this.idPuntoEmision,
      isActivated: isActivated ?? this.isActivated,
    );
  }
}
