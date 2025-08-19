
import 'dart:convert';

import 'package:yourbook/features/comments_reactions/data/model/commetn_model.dart';


GetAllCommentsResponseModel getAllCommentsResponseModelFromJson(String str) => GetAllCommentsResponseModel.fromJson(json.decode(str));

String getAllCommentsResponseModelToJson(GetAllCommentsResponseModel data) => json.encode(data.toJson());

class GetAllCommentsResponseModel {
    GetAllCommentsResponseModel({
        required this.statusCode,
        required this.data,
        required this.success,
        required this.message,
    });

    int statusCode;
    Data data;
    bool success;
    String message;

    factory GetAllCommentsResponseModel.fromJson(Map<dynamic, dynamic> json) => GetAllCommentsResponseModel(
        statusCode: json["status_code"],
        data: Data.fromJson(json["data"]),
        success: json["success"],
        message: json["message"],
    );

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
        required this.comments,
        required this.lastPage,
        required this.firstPageUrl,
        required this.path,
        required this.total,
        required this.lastPageUrl,
        required this.from,
        required this.links,
        required this.to,
        required this.currentPage,
        required this.nextPageUrl,
    });

    int ? perPage;
    List<CommentModel> comments;
    int ? lastPage;
    String firstPageUrl;
    String path;
    int ? total;
    String lastPageUrl;
    String ? nextPageUrl;
    int ? from;
    List<Link> links;
    int ? to;
    int ? currentPage;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        perPage: json["per_page"],
        comments: List<CommentModel>.from(json["data"].map((x) => CommentModel.fromJson(x))),
        lastPage: json["last_page"],
        firstPageUrl: json["first_page_url"],
        path: json["path"],
        total: json["total"],
        lastPageUrl: json["last_page_url"],
        from: json["from"],
        links: List<Link>.from(json["links"].map((x) => Link.fromJson(x))),
        to: json["to"],
        currentPage: json["current_page"],
        nextPageUrl: json['next_page_url'],
    );

    Map<dynamic, dynamic> toJson() => {
        "per_page": perPage,
        "data": List<CommentModel>.from(comments.map((x) => x.toJson())),
        "last_page": lastPage,
        "first_page_url": firstPageUrl,
        "path": path,
        "total": total,
        "last_page_url": lastPageUrl,
        "from": from,
        "links": List<dynamic>.from(links.map((x) => x.toJson())),
        "to": to,
        "current_page": currentPage,
        "next_page_url": nextPageUrl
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
