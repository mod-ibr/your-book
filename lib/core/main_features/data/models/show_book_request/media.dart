class Media {
  String? name;
  String? fileName;
  String? uuid;
  String? previewUrl;
  String? originalUrl;
  int? order;
  List<dynamic>? customProperties;
  String? extension;
  int? size;

  Media({
    this.name,
    this.fileName,
    this.uuid,
    this.previewUrl,
    this.originalUrl,
    this.order,
    this.customProperties,
    this.extension,
    this.size,
  });

  factory Media.fromJson(Map<String, dynamic> json) => Media(
        name: json['name'] as String?,
        fileName: json['file_name'] as String?,
        uuid: json['uuid'] as String?,
        previewUrl: json['preview_url'] as String?,
        originalUrl: json['original_url'] as String?,
        order: json['order'] as int?,
        customProperties: json['custom_properties'] as List<dynamic>?,
        extension: json['extension'] as String?,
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
        'extension': extension,
        'size': size,
      };
}
