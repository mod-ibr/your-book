import 'dart:convert';
import 'package:yourbook/features/profile/data/models/get_top_accounts_response/account.dart';

GetBlockedListResponse getBlockedListResponseFromJson(String str) =>
    GetBlockedListResponse.fromJson(json.decode(str));

String getBlockedListResponseToJson(GetBlockedListResponse data) =>
    json.encode(data.toJson());

class GetBlockedListResponse {
  GetBlockedListResponse({
    required this.statusCode,
    required this.data,
    required this.success,
    required this.message,
  });

  int statusCode;
  Data data;
  bool success;
  String message;

  factory GetBlockedListResponse.fromJson(Map<dynamic, dynamic> json) {
    return GetBlockedListResponse(
      statusCode: json["status_code"],
      data: Data.fromJson(json["data"]),
      success: json["success"],
      message: json["message"],
    );
  }

  Map<dynamic, dynamic> toJson() => {
        "status_code": statusCode,
        "data": data.toJson(),
        "success": success,
        "message": message,
      };
}

class Data {
  Data({
    required this.perPage,
    required this.data,
    required this.lastPage,
    required this.firstPageUrl,
    required this.path,
    required this.total,
    required this.lastPageUrl,
    required this.links,
    required this.currentPage,
  });

  int perPage;
  List<Account> data;
  int lastPage;
  String firstPageUrl;
  String path;
  int total;
  String lastPageUrl;
  List<Link> links;
  int currentPage;

  factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        perPage: json["per_page"],
        data: List<Account>.from(json["data"].map((x) => x)),
        lastPage: json["last_page"],
        firstPageUrl: json["first_page_url"],
        path: json["path"],
        total: json["total"],
        lastPageUrl: json["last_page_url"],
        links: List<Link>.from(json["links"].map((x) => Link.fromJson(x))),
        currentPage: json["current_page"],
      );

  Map<dynamic, dynamic> toJson() => {
        "per_page": perPage,
        "data": List<Account>.from(data.map((x) => x)),
        "last_page": lastPage,
        "first_page_url": firstPageUrl,
        "path": path,
        "total": total,
        "last_page_url": lastPageUrl,
        "links": List<dynamic>.from(links.map((x) => x.toJson())),
        "current_page": currentPage,
      };
}

class Link {
  Link({
    required this.active,
    required this.label,
    this.url,
  });

  bool active;
  String label;
  String? url;

  factory Link.fromJson(Map<dynamic, dynamic> json) => Link(
        active: json["active"],
        label: json["label"],
        url: json["url"],
      );

  Map<dynamic, dynamic> toJson() => {
        "active": active,
        "label": label,
        "url": url,
      };
}
