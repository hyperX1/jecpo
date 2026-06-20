
import 'package:jecpoapp/core/utils/app_context/app_context.dart';

class NotificationNavService {
  static Future<void> initService(Map<String, dynamic> data) async {
    final navigatorKey = GlobalContext.navigatorKey;
    // NotificationData item = NotificationData.fromJson(data);
    //    if (item.notificationType == 'message_screen') {
    //     navigatorKey.currentState?.pushNamedAndRemoveUntil(
    //       ChatScreen.id,
    //           (route) => route.settings.name == DashboardScreen.id,
    //       arguments: {
    //         'userId': int.parse(item.modelId),
    //         'userImage': item.image,
    //         'userName': item.title,
    //         'userType' : item.otherUserType,
    //         'isMessageScreenRegistered' : false
    //       },
    //     );
    //   }
  }
}
