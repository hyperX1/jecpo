import 'package:jecpoapp/core/api/network_response.dart';
import 'package:jecpoapp/core/api/server_settings.dart';
import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/exports.dart';
import 'api_exception.dart';

class ApiHelper {
  final Dio _dio;
  ApiHelper(this._dio);
  Duration timeOutDuration = const Duration(seconds: 30);

  Future<BaseNetworkResponse> execute({
    required Method method,
    required String url,
    bool? headerWithAuth,
    bool? isMultipart,
    bool isQueryParameter = false,
    bool urlEncodedPostReq = false,
    dynamic data,
  }) async {
    try {
      Response? response;

      final options = Options(
        followRedirects: false,
        validateStatus: (status) => true,
        headers: getApiHeaders(
          method: method,
          isMultipart: isMultipart,
          urlEncodedPostReq: urlEncodedPostReq,
          headerWithAuth: headerWithAuth,
        ),
      );
      final requestUrl = '${ApiUrl.baseUrl}$url';
      final queryParameters = isQueryParameter ? data : null;
      final bodyData = isQueryParameter ? null : data;

      switch (method) {
        case Method.get:
          response = await _dio.get(requestUrl,
              data: bodyData,
              queryParameters: queryParameters,
              options: options);
          break;
        case Method.post:
          response = await _dio
              .post(requestUrl,
              data: bodyData,
              queryParameters: queryParameters,
              options: options)
              .timeout(timeOutDuration);
          break;
        case Method.put:
          response = await _dio.put(requestUrl,
              data: bodyData,
              queryParameters: queryParameters,
              options: options);
          break;
        case Method.patch:
          response = await _dio.patch(requestUrl,
              data: bodyData,
              queryParameters: queryParameters,
              options: options);
          break;
        case Method.delete:
          response = await _dio.delete(requestUrl,
              data: bodyData,
              queryParameters: queryParameters,
              options: options);
          break;
      }

      return _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } on DioException catch (e) {
      return _returnResponse(e.response!);
    }
  }

  BaseNetworkResponse _returnResponse(Response response) {
    print('response: ${response.realUri}');
    print('response: ${response.statusCode}');
    print('response: ${response.data}');
    switch (response.statusCode) {
      case 200:
        return BaseNetworkResponse.fromJson(response.data);
      case 201:
        return BaseNetworkResponse.fromJson(response.data);
      case 400:
        throw BadRequestException(response.data["message"].toString());
      case 401:
        handleUnauthorized();
        throw UnauthorizedException(response.data["message"].toString());
      case 403:
        throw ForbiddenException(response.data["message"].toString());
      case 404:
        throw NotFoundException(response.data["message"].toString());
      case 422:
        throw UnprocessableContentException(
            response.data["message"].toString());
      case 500:
        throw InternalServerException(response.data["message"].toString());
      default:
        throw FetchDataException(
            'Error occured while Communication with Server with StatusCode : ${response.statusCode}');
    }
  }

  Map<String, dynamic>? getApiHeaders({
    required Method method,
    bool? headerWithAuth,
    bool? isMultipart,
    bool urlEncodedPostReq = false,
  }) {
    Map<String, dynamic>? header = {};
    switch (method) {
      case Method.post:
        if (headerWithAuth == true && isMultipart == true) {
          header = ServerSettings.dioHeaderWithAuth_multipart(AppConstants.TOKEN);
        } else if (headerWithAuth == true && urlEncodedPostReq) {
          header =
              ServerSettings.dioHeaderWithAuth_URLEncoded(AppConstants.TOKEN);
        } else if (headerWithAuth == true) {
          header = ServerSettings.dioHeaderWithAuth(AppConstants.TOKEN);
        } else {
          header = ServerSettings.headers;
        }
        break;
      case Method.get:
        header = headerWithAuth == true
            ? ServerSettings.dioHeaderWithAuth(AppConstants.TOKEN)
            : {
                "contentType": 'application/json',
                "Accept": "*/*",
              };
        break;
      case Method.put:
        header = headerWithAuth == true
            ? ServerSettings.dioHeaderWithAuth_multipart(AppConstants.TOKEN)
            : {
                "contentType": 'multipart/form-data',
              };
        break;
      case Method.patch:
        header = headerWithAuth == true
            ? ServerSettings.dioHeaderWithAuth_multipart(AppConstants.TOKEN)
            : {
                "contentType": 'multipart/form-data',
              };
        break;
      case Method.delete:
        header = headerWithAuth == true
            ? ServerSettings.dioHeaderWithAuth_URLEncoded(AppConstants.TOKEN)
            : ServerSettings.dioHeaderWithAuth_URLEncoded(AppConstants.TOKEN);
        break;
    }

    return header;
  }

  Future<void> handleUnauthorized() async {
    AppConstants.TOKEN = "";
    await LocalStorageHelper().removeApiToken();
    await LocalStorageHelper().removeUserType();
    await LocalStorageHelper().removeUser();
    GlobalContext.currentState?.pushNamedAndRemoveUntil(
      Routes.loginScreen,
          (route) => false,
    );
  }
}

enum Method { get, post, put, patch, delete }
