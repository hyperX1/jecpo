class ChatModel {
  int? id;
  int? chatId;
  int? senderId;
  String? senderModel;
  int? receiverId;
  String? receiverModel;
  String? message;
  String? filePath;
  int? messageType;
  int? isSeen;
  int? isBlocked;
  String? createdAt;
  String? updatedAt;

  ChatModel(
      {this.id,
        this.chatId,
        this.senderId,
        this.senderModel,
        this.receiverId,
        this.receiverModel,
        this.message,
        this.filePath,
        this.messageType,
        this.isSeen,
        this.isBlocked,
        this.createdAt,
        this.updatedAt,
      });

  ChatModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    chatId = json['chat_id'];
    senderId = json['sender_id'] is int
        ? json['sender_id']
        : int.parse(json['sender_id'].toString());

    receiverId = json['receiver_id'] is int
        ? json['receiver_id']
        : int.parse(json['receiver_id'].toString());
    senderModel = json['sender_model'];
    receiverModel = json['receiver_model'];
    message = json['message'];
    filePath = json['file_path'];
    messageType = json['message_type'] is int
        ? json['message_type']
        : int.parse(json['message_type'].toString());
    isSeen = json['is_seen'];
    isBlocked = json['is_blocked'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['chat_id'] = chatId;
    data['sender_id'] = senderId;
    data['sender_model'] = senderModel;
    data['receiver_id'] = receiverId;
    data['receiver_model'] = receiverModel;
    data['message'] = message;
    data['file_path'] = filePath;
    data['message_type'] = messageType;
    data['is_seen'] = isSeen;
    data['is_blocked'] = isBlocked;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
