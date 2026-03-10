import 'package:flutter/material.dart';
import '../domain/entities/profile_entity.dart';
import '../domain/repositories/profile_repository.dart';
import 'dart:io';
import '../../../data/services/cloudinary_service.dart';
class ProfileProvider extends ChangeNotifier {
  final ProfileRepository repo;

  ProfileProvider(this.repo);

  ProfileEntity? profile;
  bool loading = false;
  String? error;
  Future<void> loadProfile() async {
    loading = true;
    notifyListeners();

    try {
      profile = await repo.getMe();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
  Future<void> updateProfile({
  required String fullName,
  required String about,
  required List<String> interests,
  required String phone,
}) async {
  await repo.updateProfile(
    fullName: fullName,
    about: about,
    interests: interests,
    phone: phone,
  );

  await loadProfile(); // refresh profile
}
Future<void> uploadPhotos(List<File> photos) async {
  loading = true;
  notifyListeners();

  try {
    for (var file in photos) {
      final imageUrl =
          await CloudinaryService.uploadImage(file);

      if (imageUrl != null) {
        await repo.addPhoto(imageUrl);
      }
    }
  } catch (e) {
    error = e.toString();
  }

  loading = false;
  notifyListeners();
}
}
