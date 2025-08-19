import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';

class ListMediaRequest {
  String? uuid;
  MediaCollection? collection;
  String? perPage;

  ListMediaRequest({
    this.uuid,
    this.collection,
    this.perPage,
  });

  factory ListMediaRequest.fromJson(Map<String, dynamic> json) {
    return ListMediaRequest(
      uuid: json['uuid'],
      collection: json['collection'] != null
          ? (MediaCollection.values[MediaCollection.values.indexWhere(
              (element) => json['collection'] is String
                  ? (element.name ==
                      json['collection'].toString().toLowerCase())
                  : (element.index + 1 == json['collection']))])
          : null,
      perPage: json['per_page'],
    );
  }

  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'collection': collection?.name,
        'per_page': perPage,
      };
}
