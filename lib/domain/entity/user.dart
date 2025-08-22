
import 'package:admin_facturacion_app/data/data.dart';
import 'package:admin_facturacion_app/domain/logics/helpers.dart';
import 'package:flutter/material.dart';

@immutable
class AppUser extends UserInfoDataModel {
  const AppUser({
    required super.uid,
    required super.email,
    super.displayName,
    super.firstName,
    super.lastName,
    super.bio,
    super.photoUrl,
    super.coverImageUrl,
    super.deviceTokens,
    super.celular,
    super.cedulaRuc,
    super.idRol,
    super.isActivated
  });

  String get id => uid;

  String get name =>
      firstName != null && lastName != null ? '$firstName $lastName' : '???';

  String get avatar => photoUrl ?? '';
  String get cover => coverImageUrl ?? 'https://static.vecteezy.com/system/resources/previews/004/896/133/non_2x/what-you-were-looking-was-not-found-search-not-found-concept-illustration-flat-design-eps10-modern-style-graphic-element-for-landing-page-empty-state-ui-infographic-etc-vector.jpg';

  String get initials => firstName != null && lastName != null
      ? '${firstName![0]}${lastName![0]}'
      : '?';

  // adding a logic for getting 200x200 thumbnail
  // because we enabled Firebase Extension to generate thumbnail automatically
  String get avatarThumbnail => photoUrl != null
      ? Helpers.getThumbnailFromPhotoUrl(photoUrl)
      : 'https://static.vecteezy.com/system/resources/previews/004/896/133/non_2x/what-you-were-looking-was-not-found-search-not-found-concept-illustration-flat-design-eps10-modern-style-graphic-element-for-landing-page-empty-state-ui-infographic-etc-vector.jpg';

  toUserInfoDataModel() {
    return UserInfoDataModel(
      uid: uid,
      firstName: firstName,
      lastName: lastName,
      photoUrl: photoUrl,
      displayName: displayName,
      coverImageUrl: coverImageUrl,
      bio: bio,
      email: email,
      celular:celular,
      cedulaRuc: cedulaRuc,
      idRol: idRol,
      isActivated: isActivated
    );
  }

  factory AppUser.fromUserInfoDataModel(UserInfoDataModel userInfo) {
    return AppUser(
      uid: userInfo.uid,
      email: userInfo.email,
      displayName: userInfo.displayName,
      firstName: userInfo.firstName,
      lastName: userInfo.lastName,
      photoUrl: userInfo.photoUrl,
      coverImageUrl: userInfo.coverImageUrl,
      bio: userInfo.bio,
      celular: userInfo.celular,
      cedulaRuc: userInfo.cedulaRuc,
      idRol: userInfo.idRol,
      isActivated: userInfo.isActivated,
    );
  }

  factory AppUser.fromCurrentUserDataModel(CurrentUserDataModel userInfo) {
    return AppUser(
      uid: userInfo.uid,
      // since registration is with email only, this is safe
      email: userInfo.email!,
      displayName: userInfo.displayName,
      celular: userInfo.phoneNumber
      
    );
  }
}
