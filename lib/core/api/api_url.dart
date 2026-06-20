class ApiUrl {
  const ApiUrl._();

  static const baseUrl = "https://jecpobackend.trangotech.dev/api/user";

  static const String imageURL = 'https://jecpobackend.trangotech.dev/storage/';

  ///AUTH
  static final login = '/login';
  static final verify_otp = '/verify/otp';
  static final forgot_password = '/forgot';
  static final change_password = '/change/password';
  static final register = '/register';
  static final resend_otp = '/resend/otp';
  static final social_login = '/social/login';


  ///HOME
  static final categories = '/categories';
  static final homeBanners = '/home-banners';

  ///PROFILE
  static final pushNotification = '/settings/notification';
  static final profileUpdate = '/profile/update';
  static final termsAndConditions = '/terms-condition';
  static final privacyAndPolicy = '/privacy-policy';
  static final refundPolicy = '/refund-policy';
  static final faqs = '/faqs';
  static final adminDetails = '/find-admin';

  ///PRODUCTS
  static final products = '/products';
  static final allProducts = '/all-products';
  static final getFavouriteProducts = '/favorites';
  static final addFavourites = '$getFavouriteProducts/add';
  static final removeFavourites = '$getFavouriteProducts/remove';

  ///MY CART
  static final carts = '/carts';
  static final addCart = '$carts/add';
  static final cartsUpdateQuantity = '$carts/update/quanity';
  static final applyPromoCode = '/promocode/apply';

  ///SHIPPING ADDRESS
  static final getAddress = '/shipping-address';
  static final addAddress = '$getAddress/add';
  static final updateAddress = '$getAddress/update';

  ///PAYMENT CARDS
  static final getCards = '/cards';
  static final makeDefaultCard = '$getCards/default';
  static final addCard = '$getCards/add';

  ///COURIER SERVICES
  static final courierService = '/courier/services';

  ///ORDERS
  static final orders = '/orders';
  static final checkout = '$orders/checkout';
  static final myOrderCount = '$orders/count';
  static final getOrderDetails = '$orders/detail';

  ///DISPUTE
  static final disputeCenter = '/dispute/centers';
  static final addDispute = '$disputeCenter/add';

  ///NOTIFICATION
  static final notification = '/notifications';
  static final readAllNotification = '$notification/read-all';

  ///REVIEW
  static final review = '/reviews';
  static final addReview = '$review/add';
  static final getReviewData = '$review/data';

  ///CHAT
  static final chats ='/chats';
  static final messages ='/messages';
  static final setFilters ='/set-filters';
  static final uploadMedia = '$messages/upload';
}
