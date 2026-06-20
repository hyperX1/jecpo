import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:jecpoapp/configs/socket/stream_socket.dart';
import 'package:jecpoapp/core/cache/shared_prefence_storage.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/messages/data/datasource/chat_remote_data_source.dart';
import 'package:jecpoapp/features/messages/data/models/chat_message_model.dart';

class ChatBloc extends Cubit<ChatState> {
  ChatBloc() : super(LoadingState()) {
    _scrollController.addListener(_handleScrollPosition);
  }
  List<ChatModel> _messages = [];

  int? _chatId = -1;
  int? _otherUserId = -1;
  String? _otherUserType;

  UserModel? userModel;
  final _controller = TextEditingController();

  final _scrollController = ScrollController();

  final BehaviorSubject<bool> _showScrollButtonSubject =
      BehaviorSubject.seeded(false);

  final textFieldScrollController = ScrollController();
  final FocusNode chatNode = FocusNode();

  final StreamSocketHelper socketHelper = StreamSocketHelper();
  bool _isMessageScreenRegistered = true;

  bool emojiNotShowing = true;

  setChatId(int? chatId, int otherUserId, String userType,
      bool isMessageScreenRegistered) async {
    userModel = await LocalStorageHelper().retrieveUser();
    _chatId = chatId;
    _otherUserId = otherUserId;
    _otherUserType = userType;
    _isMessageScreenRegistered = isMessageScreenRegistered;
    loadChat();
  }

  loadChat() async {
    try {
      if (_chatId != null) {
        final response =
            await ChatRemoteDataSource().getChats(chatId: _chatId!);
        if (response is SuccessState) {
          debugPrint('CHAT LIST RESPONSE --> ${response.value}');
          _messages = List.from(response.value);
        }
      }
      listenToSocketMessages(userModel!.id!);
      seenChatFirstTime();

      // globalBloc.decreaseMessageCount();
    } catch (e) {
      print(e);
    } finally {
      emit(FetchedState());
    }
  }

  void listenToSocketMessages(int id) {
    if (!_isMessageScreenRegistered) {
      socketHelper.connectSocket(uID: id, uModel: 'customer');
    }
    socketHelper.listenToChatMessage();
    socketHelper.chatNotifier.addListener(() {
      final newMessage = socketHelper.chatNotifier.value;
      if (!isClosed) {
        if (newMessage.message != null) {
          final sanitizedMessage = Util.sanitizeInput(
            input: newMessage.message!,
            isPhoneNumber: userModel!.isPhoneNumber!,
            isLinks: userModel!.isLinks!,
            isExchangeEmail: userModel!.isExchangeEmail!,
          );

          newMessage.message = sanitizedMessage;
        }
        _messages.insert(0, newMessage);
        emit(MessageReceivedState());
      }
    });
  }

  seenChatFirstTime() {
    Map<String, dynamic> data = {
      'chat_id': _chatId,
      'sender_id': userModel?.id
    };
    socketHelper.setSeenIds(data);
    socketHelper.emitSeenSocket();
  }

  sendMessage() {
    if (_controller.text.trim().isEmpty) {
      return;
    }

    socketHelper.sendChatMessage(
      currentUserId: userModel!.id!,
      otherUserId: _otherUserId!,
      receiverModel: _otherUserType!,
      message: _controller.text.trim(),
    );
    socketHelper.emitSeenSocket();
    _controller.clear();
  }

  Future<void> openCamera(String? path) async {
    if (path != null) {
      EasyLoading.show(status: 'Please Wait...');
      final response = await ChatRemoteDataSource().sendFile(
          file: File(path),
          senderId: userModel!.id!,
          receiverId: _otherUserId!,
          type: 2);
      if (response is SuccessState) {
        socketHelper.sendChatMessage(
            response: response.value,
            currentUserId: userModel!.id!,
            otherUserId: _otherUserId!,
            receiverModel: _otherUserType!,
            messageType: 2);
        socketHelper.emitSeenSocket();
        EasyLoading.dismiss();
      } else if (response is ErrorState) {
        EasyLoading.dismiss();
        AppSnackBar.showErrorMessage(response.failure?.message ?? 'Error');
      }
    }
  }

  toggleEmojiKeyboard() {
    if (emojiNotShowing) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
    emojiNotShowing = !emojiNotShowing;
    emit(FetchedState());
  }

  void hideEmojiKeyboard() {
    if (!emojiNotShowing) {
      emojiNotShowing = true;
      emit(FetchedState());
    }
  }

  void _handleScrollPosition() {
    final atBottom = _scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 50;
    _showScrollButtonSubject.add(!atBottom);
  }

  @override
  close() {
    _controller.dispose();
    if (!_isMessageScreenRegistered) {
      socketHelper.disconnectSocket();
    }
    socketHelper.chatNotifier.removeListener(() {});
    textFieldScrollController.dispose();
    _scrollController.removeListener(_handleScrollPosition);
    _scrollController.dispose();
    _showScrollButtonSubject.close();
    logger.e('Chat Bloc closed');
    return super.close();
  }

  List<ChatModel> get messages => _messages.toSet().toList();
  TextEditingController get controller => _controller;
  Stream<bool> get showScrollButtonStream => _showScrollButtonSubject.stream;
  ScrollController get scrollController => _scrollController;
}

class ChatState {}

class LoadingState extends ChatState {}

class IdleState extends ChatState {}

class FetchedState extends ChatState {}

class MessageSendState extends ChatState {}

class MessageReceivedState extends ChatState {}
