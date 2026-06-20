import 'dart:convert';

import 'package:jecpoapp/exports.dart';

class BaseNetworkResponse {
  final int? status;
  final String message;
  final dynamic data;
  final String? token;
  final dynamic errors;
  final Pagination? pagination;

  BaseNetworkResponse(
      {required this.status,
        required this.message,
        this.data,
        this.token,
        this.errors,
        this.pagination
      });

  factory BaseNetworkResponse.fromRawJson(String str) {
    return BaseNetworkResponse.fromJson(json.decode(str));
  }

  factory BaseNetworkResponse.fromJson(Map<String, dynamic> json) {
    print("NetworkResponse.fromJson $json");
    return BaseNetworkResponse(
        status: json["status"],
        message: json["message"],
        data: json["data"],
        token: json["token"],
        errors: json["errors"],
      pagination: json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null
    );
  }

  Map<String, dynamic> toJson() => {
    "success": status,
    "message": message,
    "data": data,
    "token": token,
    "errors": errors,
    'pagination' : pagination
  };
}

class Pagination {
int? totalPages;
int? pageNumber;

Pagination({this.totalPages, this.pageNumber});

Pagination.fromJson(Map<String, dynamic> json) {
totalPages = json['total_pages'];
pageNumber = json['page_number'];
}

Map<String, dynamic> toJson() {
final Map<String, dynamic> data = <String, dynamic>{};
data['total_pages'] = totalPages;
data['page_number'] = pageNumber;
return data;
}
}


