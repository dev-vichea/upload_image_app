class UploadedImage {
  const UploadedImage({
    required this.fileName,
    required this.url,
    required this.size,
  });

  factory UploadedImage.fromJson(Map<String, dynamic> json) {
    return UploadedImage(
      fileName: json['fileName']?.toString() ?? 'image',
      url: json['url']?.toString() ?? '',
      size: json['size'] is int
          ? json['size'] as int
          : int.tryParse(json['size']?.toString() ?? '0') ?? 0,
    );
  }

  final String fileName;
  final String url;
  final int size;

  String get readableSize {
    if (size >= 1024 * 1024) {
      return '${(size / (1024 * 1024)).toStringAsFixed(2)} MB';
    }
    return '${(size / 1024).toStringAsFixed(1)} KB';
  }
}
