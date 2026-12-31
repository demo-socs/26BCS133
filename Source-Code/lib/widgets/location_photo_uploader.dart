import 'package:material_ui/material_ui.dart';

import '../models/user_photo.dart';
import '../services/photo_upload_service.dart';
import '../theme/dog_parks_theme.dart';

/// Reusable widget for uploading and viewing photos on a location details page.
/// Includes validation, loading indicator, and error feedback.
class LocationPhotoUploader extends StatefulWidget {
  final String placeId;
  final PhotoUploadService? uploadService;

  const LocationPhotoUploader({
    super.key,
    required this.placeId,
    this.uploadService,
  });

  @override
  State<LocationPhotoUploader> createState() => _LocationPhotoUploaderState();
}

class _LocationPhotoUploaderState extends State<LocationPhotoUploader> {
  late final PhotoUploadService _service;
  bool _isUploading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _service = widget.uploadService ?? PhotoUploadService();
  }

  Future<void> _selectAndUploadSample({
    required String fileName,
    required int sizeBytes,
  }) async {
    setState(() {
      _isUploading = true;
      _errorMessage = null;
    });

    try {
      await _service.uploadPhoto(
        placeId: widget.placeId,
        fileName: fileName,
        sizeBytes: sizeBytes,
      );
    } on PhotoValidationException catch (e) {
      if (mounted) setState(() => _errorMessage = e.message);
    } catch (_) {
      if (mounted) {
        setState(() => _errorMessage = 'Upload failed. Please try again.');
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final List<UserPhoto> photos = _service.getPhotos(widget.placeId);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(DogParksSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Community Photos (${photos.length})',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                FilledButton.icon(
                  onPressed: _isUploading
                      ? null
                      : () => _selectAndUploadSample(
                            fileName: 'park_photo_${photos.length + 1}.jpg',
                            sizeBytes: 640 * 1024,
                          ),
                  icon: _isUploading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.add_a_photo_outlined, size: 18),
                  label: Text(_isUploading ? 'Uploading…' : 'Upload'),
                ),
              ],
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: DogParksSpacing.sm),
              Container(
                padding: const EdgeInsets.all(DogParksSpacing.sm),
                decoration: BoxDecoration(
                  color: scheme.errorContainer,
                  borderRadius: BorderRadius.circular(DogParksRadius.sm),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 18,
                      color: scheme.onErrorContainer,
                    ),
                    const SizedBox(width: DogParksSpacing.sm),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onErrorContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: DogParksSpacing.sm),
            if (photos.isEmpty)
              Text(
                'No community photos yet. Upload a JPG, PNG, or WEBP (max 5 MB).',
                style: theme.textTheme.bodySmall,
              )
            else
              SizedBox(
                height: 100,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: photos.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: DogParksSpacing.sm),
                  itemBuilder: (context, index) {
                    final photo = photos[index];
                    return Container(
                      width: 120,
                      padding: const EdgeInsets.all(DogParksSpacing.sm),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(DogParksRadius.md),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.photo, color: scheme.primary),
                          const SizedBox(height: 4),
                          Text(
                            photo.fileName,
                            style: theme.textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
