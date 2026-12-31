/// Represents a user-uploaded photo associated with a dog-friendly location.
class UserPhoto {
  final String id;
  final String placeId;
  final String fileName;
  final int sizeBytes;
  final DateTime uploadedAt;

  const UserPhoto({
    required this.id,
    required this.placeId,
    required this.fileName,
    required this.sizeBytes,
    required this.uploadedAt,
  });
}
