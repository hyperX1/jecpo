class AppConstants {
  // Private constructor
  AppConstants._privateConstructor();

  // Singleton instance
  static final AppConstants _instance = AppConstants._privateConstructor();

  // Factory constructor
  factory AppConstants() {
    return _instance;
  }

  // Placeholder image URL
  static String placeHolderImage =
      'https://media.istockphoto.com/id/1147544807/vector/thumbnail-image-vector-graphic.jpg?s=612x612&w=0&k=20&c=rnCKVbdxqkjlcs3xH87-9gocETqpspHFXu5dIGB4wuM=';
  static var TOKEN = "";
  static var FCM_TOKEN = "123";
}
