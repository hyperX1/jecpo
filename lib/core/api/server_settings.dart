
import 'package:jecpoapp/exports.dart';

class ServerSettings {
  //dev url
  static const String uploadBaseURL = '${ApiUrl.baseUrl}uploads/users/';
  static const String imageMoodsUrl = '${ApiUrl.baseUrl}uploads/moods/';
  static const String groupImagesURL = '${ApiUrl.baseUrl}uploads/groups/';
  static const String chatImageUrl = '${ApiUrl.baseUrl}uploads/chats/';

  //dev socket
  static const socketURL = "http://sockettwogold.trangotech.dev:3035";

  static var headers = {
    //"Content-Type": "application/x-www-form-urlencoded",
    "Content-Type": "application/json",
    "X-Requested-With": "XMLHttpRequest",
    'Accept': '*/*',
  };

  static var headersURLEncoded = {
    "Content-Type": "application/x-www-form-urlencoded",
    // "Content-Type": "application/json",
    'Accept': '*/*',
  };

  static Map<String, String> headerWithAuth(String bearerToken) {
    var headerWithAuth = {
      'Authorization': 'Bearer $bearerToken',
      'Accept': 'application/json',
    };
    return headerWithAuth;
  }

  static Map<String, String> dioHeaderWithAuth(String bearerToken) {
    var headerWithAuth = {
      "contentType": 'application/json',
      'Authorization': 'Bearer $bearerToken',
      "Accept": "*/*"
    };
    return headerWithAuth;
  }

  static Map<String, String> dioHeaderWithAuth_multipart(String bearerToken) {
    var headerWithAuth = {
      "contentType": 'multipart/form-data',
      'Authorization': 'Bearer $bearerToken',
      "Accept": "*/*"
    };
    return headerWithAuth;
  }

  static Map<String, String> dioHeaderPlain(String bearerToken) {
    var headerWithAuth = {
      'Authorization': 'Bearer $bearerToken',
      'Accept': 'application/json',
      'Content-Type': 'application/json; charset=utf-8'
    };
    return headerWithAuth;
  }

  static Map<String, String> dioHeaderWithAuth_URLEncoded(String bearerToken) {
    var headerWithAuth = {
      "contentType": 'application/x-www-form-urlencoded',
      'Authorization': 'Bearer $bearerToken',
      "Accept": "application/json"
    };
    return headerWithAuth;
  }

  static Map<String, String> headerWithAuthJson(String bearerToken) {
    var headerWithAuth = {
      'Authorization': 'Bearer $bearerToken',
    };
    return headerWithAuth;
  }
}
