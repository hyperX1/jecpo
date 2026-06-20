class NotificationEntity {
  String image;
  String title;
  String content;
  bool isSeen;

  NotificationEntity({
    required this.image,
    required this.title,
    required this.content,
    required this.isSeen,
  });

  // copyWith method
  NotificationEntity copyWith({
    String? image,
    String? title,
    String? content,
    bool? isSeen,
  }) {
    return NotificationEntity(
      image: image ?? this.image,
      title: title ?? this.title,
      content: content ?? this.content,
      isSeen: isSeen ?? this.isSeen,
    );
  }

  // Overriding == operator
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is NotificationEntity &&
        other.image == image &&
        other.title == title &&
        other.content == content &&
        other.isSeen == isSeen;
  }

  // Overriding hashCode
  @override
  int get hashCode {
    return image.hashCode ^ title.hashCode ^ content.hashCode ^ isSeen.hashCode;
  }
}
