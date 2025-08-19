class MediaData {
  String? name;
  String? fileName;
  String? uuid;
  String? previewUrl;
  String? originalUrl;
  int? order;
  List<dynamic>? customProperties;
  String? fileExtension;
  int? size;

  MediaData({
    this.name,
    this.fileName,
    this.uuid,
    this.previewUrl,
    this.originalUrl,
    this.order,
    this.customProperties,
    this.fileExtension,
    this.size,
  });

  factory MediaData.fromJson(Map<String, dynamic> json) => MediaData(
        name: json['name'] as String?,
        fileName: json['file_name'] as String?,
        uuid: json['uuid'] as String?,
        previewUrl: json['preview_url'] as String?,
        originalUrl: json['original_url'] as String?,
        order: json['order'] as int?,
        customProperties: json['custom_properties'] as List<dynamic>?,
        fileExtension: json['extension'] as String?,
        size: json['size'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'file_name': fileName,
        'uuid': uuid,
        'preview_url': previewUrl,
        'original_url': originalUrl,
        'order': order,
        'custom_properties': customProperties,
        'extension': fileExtension,
        'size': size,
      };
}
