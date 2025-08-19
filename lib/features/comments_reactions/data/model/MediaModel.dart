class MediaModel {
  MediaModel({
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
      this.collectionName,});

  MediaModel.fromJson(dynamic json) {
    name = json['name'];
    fileName = json['file_name'];
    uuid = json['uuid'];
    previewUrl = json['preview_url'];
    originalUrl = json['original_url'];
    order = json['order'];
    if (json['custom_properties'] != null) {
      customProperties = [];
      json['custom_properties'].forEach((v) {
        customProperties?.add(v);
      });
    }
    extension = json['extension'];
    size = json['size'];
    type = json['type'];
    createdAt = json['created_at'];
    collectionName = json['collection_name'];
  }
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
  String? createdAt;
  String? collectionName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['file_name'] = fileName;
    map['uuid'] = uuid;
    map['preview_url'] = previewUrl;
    map['original_url'] = originalUrl;
    map['order'] = order;
    if (customProperties != null) {
      map['custom_properties'] = customProperties?.map((v) => v.toJson()).toList();
    }
    map['extension'] = extension;
    map['size'] = size;
    map['type'] = type;
    map['created_at'] = createdAt;
    map['collection_name'] = collectionName;
    return map;
  }

}