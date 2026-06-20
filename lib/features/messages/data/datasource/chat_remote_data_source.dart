import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/messages/data/models/chat_message_model.dart';
import 'package:jecpoapp/features/messages/data/models/messages_model.dart';

class ChatRemoteDataSource {
  Future<AppResultState> getMessage({String? query}) async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.chats,
          headerWithAuth: true,
          isQueryParameter: true,
          data: {'q': query, 'page': 1, 'per_page': 999});
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        Iterable list = result.data;
        List<MessagesModel> messages =
            list.map((model) => MessagesModel.fromJson(model)).toList();
        return AppResultState.success(messages);
      } else {
        return AppResultState.error(
            Failure(message: result.message, errorCode: result.status ?? 0));
      }
    } on ApiException catch (error) {
      return AppResultState.error(Failure(message: error.message));
    } catch (e) {
      logger.e(e);

      return AppResultState.error(Failure(
        message: e.toString(),
      ));
    }
  }

  Future<AppResultState> getChats({required int chatId}) async {
    try {
      final result = await _helper.execute(
          method: Method.get,
          url: ApiUrl.messages,
          headerWithAuth: true,
          isQueryParameter: true,
          data: {'chat_id': chatId, 'page': 1, 'per_page': 999});
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        Iterable list = result.data;
        List<ChatModel> messages = list.map((model) => ChatModel.fromJson(model)).toList();
        return AppResultState.success(messages);
      } else {
        return AppResultState.error(
            Failure(message: result.message, errorCode: result.status ?? 0));
      }
    } on ApiException catch (error) {
      return AppResultState.error(Failure(message: error.message));
    } catch (e) {
      logger.e(e);

      return AppResultState.error(Failure(
        message: e.toString(),
      ));
    }
  }

  Future<AppResultState> sendFile(
      {required File file,
        required int senderId,
        required int receiverId,
        required int type}) async {
    try {
      final result = await _helper.execute(
          method: Method.post,
          isMultipart: true,
          url: ApiUrl.uploadMedia,
          headerWithAuth: true,
          data: FormData.fromMap({
            'sender_id': senderId,
            'receiver_id': receiverId,
            'sender_model': 'customer',
            'receiver_model': 'vendor',
            'type': type,
              'file': await MultipartFile.fromFile(
                file.path,
                filename: file.path.split('/').last,
              ),
          }));
      if (result.status == NetworkStatusConstants.STATUS_CODE_OK) {
        ChatModel model = ChatModel.fromJson(result.data);
        return AppResultState.success(model);
      } else {
        return AppResultState.error(
            Failure(message: result.message, errorCode: result.status ?? 0));
      }
    } on ApiException catch (error) {
      return AppResultState.error(Failure(message: error.message));
    } catch (e) {
      logger.e(e);

      return AppResultState.error(Failure(
        message: e.toString(),
      ));
    }
  }

  // TODO: implement _helper
  ApiHelper get _helper => ApiHelper(Dio());
}
