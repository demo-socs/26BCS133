import '../models/user_photo.dart';

/// Exception thrown when an uploaded image fails validation.
class PhotoValidationException implements Exception {
  final String message;

  const PhotoValidationException(this.message);

  @override
  String toString() => message;
}

/// Validates and stores user-uploaded location photos offline.
class PhotoUploadService {
  static const int maxFileSizeBytes = 5 * 1024 * 1024; // 5 MB
  static const Set<String> allowedExtensions = {'jpg', 'jpeg', 'png', 'webp'};

  final Map<String, List<UserPhoto>> _photosByPlace = {};

  List<UserPhoto> getPhotos(String placeId) {
    return List.unmodifiable(_photosByPlace[placeId] ?? const []);
  }

  /// Validates file extension and size before adding the photo.
  void validate({required String fileName, required int sizeBytes}) {
    final trimmed = fileName.trim();
    if (trimmed.isEmpty || !trimmed.contains('.')) {
      throw const PhotoValidationException(
        'Please select a valid image file (JPG, PNG, or WEBP).',
      );
    }

    final ext = trimmed.split('.').last.toLowerCase();
    if (!allowedExtensions.contains(ext)) {
      throw PhotoValidationException(
        'Unsupported format ".$ext". Allowed: JPG, JPEG, PNG, WEBP.',
      );
    }

    if (sizeBytes <= 0) {
      throw const PhotoValidationException('The selected image is empty.');
    }

    if (sizeBytes > maxFileSizeBytes) {
      throw const PhotoValidationException(
        'Image is too large. Maximum allowed size is 5 MB.',
      );
    }
  }

  Future<UserPhoto> uploadPhoto({
    required String placeId,
    required String fileName,
    required int sizeBytes,
  }) async {
    validate(fileName: fileName, sizeBytes: sizeBytes);
    await Future<void>.delayed(const Duration(milliseconds: 500));

    final photo = UserPhoto(
      id: '${placeId}_${DateTime.now().millisecondsSinceEpoch}',
      placeId: placeId,
      fileName: fileName,
      sizeBytes: sizeBytes,
      uploadedAt: DateTime.now(),
    );

    _photosByPlace.putIfAbsent(placeId, () => []).add(photo);
    return photo;
  }
}
