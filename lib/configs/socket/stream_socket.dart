import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/messages/data/models/chat_message_model.dart';
import 'package:jecpoapp/features/messages/data/models/messages_model.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'package:socket_io_client/socket_io_client.dart';

class StreamSocketHelper {
  //Singleton
  static final StreamSocketHelper _singleton = StreamSocketHelper._internal();

  factory StreamSocketHelper() => _singleton;

  StreamSocketHelper._internal();

  //Stream data
  ValueNotifier<MessagesModel> messageNotifier = ValueNotifier(MessagesModel());
  ValueNotifier<ChatModel> chatNotifier = ValueNotifier(ChatModel());
  ValueNotifier<bool> isSocketConnected = ValueNotifier(false);
  ValueNotifier<int> seenNotifier = ValueNotifier(0);

  ValueNotifier<String> chatMessageRefreshNotifier = ValueNotifier('');

  //Socket
  Socket? _socket;
  late Timer _timer;

  final String _socketURL = "http://socketjecpo.trangotech.dev:3041";

  int _userID = -1;
  String _userModel = "";
  int _recipientID = -1;
  int _chatID = -1;

  void connectSocket({
    required int uID,
    required String uModel,
  }) {
    _userID = uID;
    _userModel = uModel;
    if (_socket?.connected == true) {
      isSocketConnected.value = true;
    }

    try {
      _socket = io.io(
          _socketURL,
          OptionBuilder()
              // .setPath('/rt')
              .setTransports(['websocket'])
              // .disableAutoConnect()
              .enableReconnection()
              .disableReconnection()
              .enableForceNew()
              .setExtraHeaders({
                'Connection': 'Upgrade',
                "Access-Control-Allow-Origin": "*",
              })
              .build());

      // Connect to websocket
      _socket?.connect();

      _socket?.onConnect((data) {
        debugPrint('SOCKET CONNECTED: ${_socket?.id}');
        isSocketConnected.value = true;
        listenToChatMessageRefresh();
        connectUserMessageTab();
        _timer = Timer.periodic(
          const Duration(minutes: 1),
          (timer) => _socket?.emit(
            'ping',
          ),
        );
      });

      // _socket?.onReconnecting((data) {
      //   debugPrint('SOCKET RECONNECTING: ${_socket?.id}');
      // });

      _socket?.onReconnect((data) {
        debugPrint('SOCKET RECONNECTED: ${_socket?.id}');
      });

      _socket?.onReconnectAttempt((data) =>
          {debugPrint('SOCKET RECONNECTION ATTEMPT: ${_socket?.id}')});

      _socket?.onDisconnect((data) {
        debugPrint('SOCKET DISCONNECTED: $data');
        _timer.cancel();
        //addResponse('SOCKET DISCONNECTED: ${data}');
      });

      _socket?.on('connect_error', (data) {
        debugPrint('SOCKET CONNECTION ERROR: $data');
        //addResponse('SOCKET CONNECTION ERROR: ${data}');
      });
      _socket?.on('connect_timeout', (data) {
        debugPrint('SOCKET CONNECTION TIMEOUT: $data');
        //addResponse('SOCKET CONNECTION TIMEOUT: ${data}');
      });
      _socket?.on('error', (data) {
        debugPrint('SOCKET ERROR: $data');
        //addResponse('SOCKET ERROR: ${data}');
      });
      _socket?.on('ping', (data) {
        debugPrint('SOCKET ping: $data');
        //addResponse('SOCKET ERROR: ${data}');
      });
      _socket?.on('pong', (data) {
        debugPrint('SOCKET pong: $data');
        //addResponse('SOCKET ERROR: ${data}');
      });
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void connectUserMessageTab() {
    final json = {
      "user_id": _userID,
      "user_model": _userModel,
    };
    _socket?.emit('connect_user', json);
    _socket?.on('connect_user', (data) {
      debugPrint("LISTENING TO EVENT MESSAGE TAB 'connect_user' $data");
    });
  }

  void listenToSeenMessage() {
    _socket?.on('seen', (data) {
      debugPrint("Socket LISTENED to seen: $data");
      messageNotifier.value = data["chat_id"];
      messageNotifier.notifyListeners();
    });
  }

  void listenToMessage() {
    _socket?.on('message', (data) {
      debugPrint("LISTENED to Message: $data");

      final senderImage = data['sender_image'] as String?;
      final senderName = data['sender_name'] as String?;
      final senderId = data['sender_id'];
      final messageData = Map<String, dynamic>.from(data);

      final user = UserModel(
        id: senderId is int ? senderId : int.parse(senderId.toString()),
        name: senderName,
        image: senderImage,
      );
      final message = MessagesModel(
          id: messageData['id'],
          chatId: messageData['chat_id'],
          otherUserId: messageData['receiver_id'] is int
              ? messageData['receiver_id']
              : int.parse(messageData['receiver_id'].toString()),
          user: user,
          messageType: messageData['message_type'] is int
              ? messageData['message_type']
              : int.parse(messageData['message_type'].toString()),
          filePath: messageData['file_path'],
          message: messageData['message'],
          createdAt: messageData['created_at'],
          unseenCount: messageData['unseenMessagesCount']);
      messageNotifier.value = message;
    });
  }

  void listenToChatMessage() {
    _socket?.on('message', (data) {
      debugPrint("LISTENED to Chat Message: $data");

      final c = ChatModel.fromJson(data);
      chatNotifier.value = c;
    });
  }

  void setSeenIds(Map<String, dynamic> data) {
    _chatID = data['chat_id'];
    _recipientID = data['sender_id'];
  }

  void sendChatMessage(
      {ChatModel? response,
      required int currentUserId,
      required int otherUserId,
      required String receiverModel,
      String? message,
      int? messageType}) {
    Map<String, dynamic> data = {
      "sender_id": currentUserId,
      "sender_model": 'customer',
      'message_type': messageType ?? 1,
      "receiver_id": otherUserId,
      "receiver_model": receiverModel,
      "created_at": DateTime.now().toIso8601String()
    };

    if (response != null) {
      data['file_path'] = response.filePath;
      data['id'] = response.id;
      data['chat_id'] = response.chatId;
    } else if (message != null) {
      data['message'] = message;
    }

    _socket?.emit("message", data);
  }

  void listenToChatMessageRefresh() {
    _socket?.on('chat_message', (data) {
      debugPrint("LISTENED to chat_message: $data");
      chatMessageRefreshNotifier.value = 'refresh';
      chatMessageRefreshNotifier.notifyListeners();
    });
  }

  void emitSeenSocket() {
    final json = {
      "user_id": _userID,
      "sender_id": _recipientID,
    };
    json['chat_id'] = _chatID;

    debugPrint(
      "Socket Emit from seen => $json",
    );
    _socket?.emit('seen', json);
  }

  void disconnectSocket() {
    _socket?.disconnect();
  }
}
