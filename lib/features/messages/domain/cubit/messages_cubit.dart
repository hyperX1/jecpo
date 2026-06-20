import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jecpoapp/configs/socket/stream_socket.dart';
import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/messages/data/datasource/chat_remote_data_source.dart';
import 'package:jecpoapp/features/messages/data/models/messages_model.dart';
import 'package:rxdart/rxdart.dart';

class MessagesCubit extends Cubit<List<MessagesModel>> {
  final StreamSocketHelper socketHelper = StreamSocketHelper();
  final BehaviorSubject<List<MessagesModel>> _messagesSubject =
      BehaviorSubject<List<MessagesModel>>.seeded([]);
  final BehaviorSubject<String> _searchSubject =
      BehaviorSubject<String>.seeded('');
  Stream<List<MessagesModel>> get messagesStream => _messagesSubject.stream;
  Stream<String> get searchStream => _searchSubject.stream;
  UserModel? _currentUser;
  MessagesCubit() : super([]) {
    initChat();
  }

  Future<void> initChat() async {
    _currentUser = await LocalStorageHelper().retrieveUser();
    await loadInitialMessages();
    listenToSocketMessages();
  }

  Future<void> loadInitialMessages({String? query}) async {
    try {
      final response = await ChatRemoteDataSource().getMessage(query: query);
      debugPrint('MESSAGES LIST RESPONSE --> $response');
      if (response is SuccessState) {
        _messagesSubject.add(response.value);
        if (query == null) {
          socketHelper.connectSocket(
            uID: _currentUser!.id!,
            uModel: 'customer',
          );
        }
      }
    } catch (e) {
      print(e);
      _messagesSubject.addError(e);
    }
  }

  void listenToSocketMessages() {
    socketHelper.listenToMessage();
    socketHelper.messageNotifier.addListener(() {
      final newMessage = socketHelper.messageNotifier.value;

      if (newMessage.id != null) {
        final List<MessagesModel> updatedMessages =
            List.from(_messagesSubject.value);
        int indexWhere = updatedMessages
            .indexWhere((element) => element.chatId == newMessage.chatId);

        if (indexWhere == -1) {
          updatedMessages.add(newMessage);
        } else {
          updatedMessages[indexWhere] = newMessage.copyWith(
            createdAt: newMessage.createdAt,
            message: newMessage.message,
            unseenCount: updatedMessages[indexWhere].unseenCount! + 1,
            messageType: newMessage.messageType,
            filePath: newMessage.filePath,
          );
        }
        if (!isClosed) {
          _messagesSubject.add(List.from(updatedMessages));
        }
      }
    });
  }

  void searchMessages(String query) {
    _searchSubject.add(query);
    loadInitialMessages(query: query);
  }

  Stream<List<MessagesModel>> get filteredMessagesStream =>
      Rx.combineLatest2(messagesStream, searchStream,
          (List<MessagesModel> messages, String query) {
        if (query.isEmpty) return messages;
        return messages
            .where((element) =>
                element.message!.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });

  void updateMessage(MessagesModel updatedMessage) {
    final messages = _messagesSubject.value;

    final index = messages
        .indexWhere((message) => message.chatId == updatedMessage.chatId);
    messages[index].unseenCount = 0;
    _messagesSubject.add(List.from(messages));
  }

  @override
  Future<void> close() {
    // _messagesSubject.close();
    _searchSubject.close();
    socketHelper.disconnectSocket();
    socketHelper.messageNotifier.removeListener(() {});
    return super.close();
  }
}
