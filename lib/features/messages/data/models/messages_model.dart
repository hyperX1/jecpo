import 'package:jecpoapp/features/auth/data/models/user_model.dart';

class MessagesModel {
  int? id;
  int? chatId;
  int? otherUserId;
  UserModel? user;
  int? messageType;
  String? receiverModel;
  String? message;
  String? filePath;
  int? unseenCount;
  String? createdAt;

  MessagesModel(
      {this.id,
        this.chatId,
        this.otherUserId,
        this.user,
        this.messageType,
        this.receiverModel,
        this.message,
        this.filePath,
        this.unseenCount,
        this.createdAt});


  MessagesModel copyWith({
    int? id,
    int? chatId,
    int? otherUserId,
    UserModel? user,
    int? messageType,
    String? message,
    String? filePath,
    int? unseenCount,
    String? createdAt,
  }) {
    return MessagesModel(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      otherUserId: otherUserId ?? this.otherUserId,
      user: user ?? this.user,
      messageType: messageType ?? this.messageType,
      message: message ?? this.message,
      filePath: filePath ?? this.filePath,
      unseenCount: unseenCount ?? this.unseenCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  MessagesModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    chatId = json['chat_id'];
    otherUserId = json['other_user_id'];
    user = json['user'] != null ? UserModel.fromJson(json['user']) : null;
    messageType = json['message_type'];
    receiverModel = json['receiver_model'];
    message = json['message'];
    filePath = json['file_path'];
    unseenCount = json['unseen_count'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['chat_id'] = chatId;
    data['other_user_id'] = otherUserId;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['message_type'] = messageType;
    data['receiver_model'] = receiverModel;
    data['message'] = message;
    data['file_path'] = filePath;
    data['unseen_count'] = unseenCount;
    data['created_at'] = createdAt;
    return data;
  }
}
