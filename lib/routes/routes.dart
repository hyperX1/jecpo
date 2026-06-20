import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/chat/pages/chat_screen.dart';
import 'package:jecpoapp/features/checkout/presentation/pages/add_delivery_address.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/presentation/pages/dispute_center_view.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/presentation/pages/disputed_product_view.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/favourite/presentation/favourite_view.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/presentation/pages/my_orders_view.dart';
import 'package:jecpoapp/features/chat/pages/chat_filter_view.dart';
import 'package:jecpoapp/features/messages/presentation/pages/messages_view.dart';

class Routes {
  static String splashScreen = '/SplashScreen';
  static String getStartedScreen = '/GetStartedScreen';
  static String loginScreen = '/LoginScreen';
  static String registerScreen = '/RegisterScreen';
  static String forgetPasswordScreen = '/ForgetPasswordScreen';
  static String otpVerificationScreen = '/OTPVerificationScreen';
  static String setNewPasswordScreen = '/SetNewPasswordScreen';
  static String homeScreen = '/HomeScreen';
  static String baseScreen = '/BaseScreen';

  static String settings = '/settings';
  static String menuView = '/menu_view';
  static String itemView = '/item_view';
  static String barDetail = '/bar_detail';
  static String barDetailProfile = '/bar_detail_profile';
  static String walkthrough = '/walkthrough';
  static String dashboard = '/dashboard';
  static String productDetailScreen = '/product_detail_screen';
  static String checkoutScreen = '/checkout_screen';
  static String checkoutSuccessfulView = '/checkout_successful_view';
  static String courierView = '/courier_screen';
  static String myOrdersView = '/my_orders_screen';
  static String writeReviewView = '/write_review_screen';
  static String reviewView = '/review_screen';
  static String favouriteView = '/favourite_screen';
  static String termsAndPrivacyView = '/terms_and_privacy_screen';
  static String helpSupportView = '/help_support_screen';
  static String editProfileView = '/edit_profile_screen';
  static String managePaymentCardView = '/manage_payment_card_screen';
  static String changePasswordView = '/change_password_screen';
  static String disputeCenterView = '/dispute_center_screen';
  static String messagesView = '/messages_screen';
  static String chatView = '/chat_screen';
  static String faqView = '/faq_screen';
  static String refundPolicyView = '/refund_policy_screen';
  static String notificationView = '/notification_screen';
  static String disputedProductView = '/disputed_product_screen';
  static String categoryView = '/category_screen';
  static String addDeliveryAddressView = '/add_delivery_address_screen';
  static String liveChatView = '/live_chat_screen';
  static String chatFilterView = '/chat_filter_view';

  static getRoutes(context) => {
        Routes.splashScreen: (context) => const SplashScreen(),
        Routes.loginScreen: (context) => LoginPage(),
        Routes.registerScreen: (context) => RegisterPage(),
        Routes.otpVerificationScreen: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return OtpScreen(isFromForgetPassword: args?['isFromForgetPassword']);
        },
        Routes.forgetPasswordScreen: (context) => ForgetPassword(),
        Routes.setNewPasswordScreen: (context) => SetNewPassword(),
        Routes.dashboard: (context) => DashboardView(),
        Routes.productDetailScreen: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return ProductDetailView(id: args?['id']);
        },
        Routes.checkoutScreen: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return CheckoutView(
            code: args?['code'],
          );
        },
        Routes.checkoutSuccessfulView: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          Iterable list = args?['products'];
          final model = list.map((e) => Cart.fromJson(e)).toList();
          return CheckoutSuccessfulView(productModel: model);
        },
        Routes.courierView: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return CourierView(
            checkoutModel: args?['checkout'],
          );
        },
        Routes.myOrdersView: (context) => MyOrdersView(),
        Routes.favouriteView: (context) => FavouriteView(),
        Routes.reviewView: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return ReviewsView(
            productId: args?['product_id'],
          );
        },
        Routes.helpSupportView: (context) => HelpAndSupportView(),
        Routes.editProfileView: (context) => EditProfileView(),
        Routes.managePaymentCardView: (context) => ManagePaymentCardView(),
        Routes.changePasswordView: (context) => ChangePasswordView(),
        Routes.disputeCenterView: (context) => DisputeCenterView(),
        Routes.messagesView: (context) => MessagesView(),
        Routes.faqView: (context) => FaqView(),
        Routes.refundPolicyView: (context) => RefundPolicyView(),
        Routes.notificationView: (context) => NotificationView(),
        Routes.addDeliveryAddressView: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return AddDeliveryAddressView(
            isEditModel: args?['is_edit_model'],
          );
        },
        Routes.chatFilterView: (context) => ChatFilterView(),
        Routes.categoryView: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return CategoryView(
            id: args?['id'],
            categories: args?['categories_list'],
          );
        },
        Routes.chatView: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return ChatScreen(
              userName: args?['userName'],
              userImage: args?['userImage'],
              chatId: args?['chatId'],
              userId: args?['userId'],
              userType: args?['userType'],
              isMessageScreenRegistered:
                  args?['isMessageScreenRegistered'] ?? true);
        },
        Routes.disputedProductView: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return DisputedProductView(
            orderEntity: args?['order_entity'],
            orderId: args?['order_id'],
            orderStatus: args?['order_status'],
          );
        },
        Routes.termsAndPrivacyView: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return TermsAndPrivacyView(isPrivacy: args?['is_privacy'] ?? false);
        },
        Routes.writeReviewView: (context) {
          final args = ModalRoute.of(context)?.settings.arguments
              as Map<String, dynamic>?;
          return WriteReviewView(
            orderEntity: args?['order_entity'],
            orderStatus: args?['order_status'],
          );
        },
      };
}
