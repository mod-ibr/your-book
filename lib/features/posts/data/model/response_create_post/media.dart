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
  String? type;
  DateTime? createdAt;
  String? collectionName;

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
    this.type,
    this.createdAt,
    this.collectionName,
  });

  @override
  String toString() {
    return 'Media(name: $name, fileName: $fileName, uuid: $uuid, previewUrl: $previewUrl, originalUrl: $originalUrl, order: $order, customProperties: $customProperties, extension: $extension, size: $size, type: $type, createdAt: $createdAt, collectionName: $collectionName)';
  }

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
        type: json['type'] as String?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        collectionName: json['collection_name'] as String?,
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
        'type': type,
        'created_at': createdAt?.toIso8601String(),
        'collection_name': collectionName,
      };
}
