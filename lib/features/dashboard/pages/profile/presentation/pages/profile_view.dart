import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:jecpoapp/features/dashboard/domain/bloc/dahboard_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/domain/bloc/profile_bloc/profile_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/widgets/my_order_card.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/widgets/profile_appbar.dart';
import 'package:jecpoapp/widgets/custom_switch.dart';
import 'package:jecpoapp/widgets/simple_dialog.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final ValueNotifier<bool> _switchNotifier = ValueNotifier(false);

  final ValueNotifier<int> _currentPageNotifier = ValueNotifier(0);
  UserModel? _user;
  int pendingOrders = 0;
  int deliveredOrders = 0;

  @override
  void dispose() {
    _switchNotifier.dispose();
    _currentPageNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProfileBloc>()
        ..add(UserDetailsEvent())
        ..add(MyOrdersCountEvent()),
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is UserErrorState) {
            AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
          } else if (state is MyOrderDetailsErrorState) {
            AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
          } else if (state is UserDetailSuccessState) {
            _user = state.userModel;
            _switchNotifier.value =
                _user?.settings?.pushNotification == 1 ? true : false;
          } else if (state is UpdatePushErrorState) {
            if (state.failure?.message == null) {
              _switchNotifier.value ? false : true;
            }
            AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
          } else if (state is UpdatePushSuccessState) {
            _user = state.userModel;
            _switchNotifier.value =
                _user?.settings?.pushNotification == 1 ? true : false;
          } else if (state is MyOrderDetailsSuccessState) {
            pendingOrders = state.pendingOrders;
            deliveredOrders = state.deliveredOrders;
          }
        },
        builder: (context, state) {
          final bloc = context.read<ProfileBloc>();

          if (state is UserLoadingState) {
            return profileShimmer();
          }
          return Scaffold(
            backgroundColor: AppColors.grayF3F3F3,
            appBar: CustomAppBar(
                backgroundColor: AppColors.primaryColor,
                showBackButton: false,
                height: 90.h,
                customBottom: ProfileAppbar(
                  user: _user,
                )),
            body: SingleChildScrollView(
              padding: EdgeInsets.all(10.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  state is MyOrderDetailsLoadingState
                      ? Center(child: textShimmer(width: 250))
                      : MyOrderCard(
                          pendingOrders: pendingOrders,
                          deliveredOrders: deliveredOrders,
                        ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                        color: AppColors.whiteFAFAFA,
                        borderRadius: BorderRadius.circular(12.r)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Track Package",
                          style: Theme.of(context).primaryTextTheme.titleMedium,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        CarouselSlider.builder(
                            options: CarouselOptions(
                                height: 55.h,
                                viewportFraction: 1,
                                enlargeCenterPage: true,
                                initialPage: 0,
                                enableInfiniteScroll: false,
                                reverse: false,
                                autoPlay: false,
                                autoPlayInterval: Duration(seconds: 3),
                                autoPlayAnimationDuration:
                                    Duration(milliseconds: 800),
                                autoPlayCurve: Curves.fastOutSlowIn,
                                scrollDirection: Axis.horizontal,
                                onPageChanged: (value, a) {
                                  _currentPageNotifier.value = value;
                                }),
                            itemCount: 5,
                            itemBuilder: (BuildContext context, int itemIndex,
                                int pageViewIndex) {
                              return Container(
                                width: double.maxFinite,
                                padding: EdgeInsets.symmetric(horizontal: 10.w),
                                decoration: BoxDecoration(
                                    color: AppColors.whiteEFEFEF,
                                    borderRadius: BorderRadius.circular(12.r)),
                                child: Row(
                                  children: [
                                    Image.network(
                                      height: 40.h,
                                      "https://www.pngplay.com/wp-content/uploads/6/Red-White-Adidas-Shoes-PNG.png",
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(
                                      width: 20.w,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Delivered",
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall,
                                          ),
                                          Text(
                                            "Your package has been delivered. Tap here to share a review",
                                            style: myTextStyle.gilroy_8wSmall
                                                .copyWith(
                                                    color:
                                                        AppColors.dark565656),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              );
                            }),
                        SizedBox(
                          height: 10.h,
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: ValueListenableBuilder<int>(
                            valueListenable: _currentPageNotifier,
                            builder: (context, index, _) {
                              return AnimatedSmoothIndicator(
                                activeIndex: index,
                                count: 5,
                                effect: ExpandingDotsEffect(
                                    dotHeight: 4.h,
                                    dotWidth: 6.w,
                                    spacing: 2,
                                    activeDotColor: AppColors.primaryColor,
                                    dotColor: AppColors.grayD9D9D9),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                        color: AppColors.whiteFAFAFA,
                        borderRadius: BorderRadius.circular(12.r)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Account Settings",
                          style: Theme.of(context).primaryTextTheme.titleMedium,
                        ),
                        buildItem(context,
                            icon: Assets.svg.icAvatar.path,
                            text: "Edit Profile", onTap: () async {
                          await Navigator.pushNamed(
                              context, Routes.editProfileView);
                          bloc.add(UserDetailsEvent());
                        }),
                        buildItem(context,
                            icon: Assets.svg.icDoc.path,
                            text: "My Orders",
                            onTap: () => Navigator.pushNamed(
                                context, Routes.myOrdersView)),
                        buildItem(context,
                            icon: Assets.svg.icDoc.path,
                            text: "Dispute Center",
                            onTap: () => Navigator.pushNamed(
                                context, Routes.disputeCenterView)),
                        ValueListenableBuilder(
                          valueListenable: _switchNotifier,
                          builder: (context, switchValue, _) {
                            return buildItem(context,
                                icon: Assets.svg.icBell.path,
                                text: "Push Notification",
                                suffixWidget: CustomSwitch(
                                    value: switchValue,
                                    activeColor: AppColors.darkC9C9C9,
                                    inactiveColor: AppColors.darkC9C9C9,
                                    thumbColor: switchValue
                                        ? AppColors.primaryColor
                                        : Colors.white,
                                    onChanged: (value) {
                                      _switchNotifier.value = value;
                                      Future.delayed(
                                          Duration(milliseconds: 500), () {
                                        bloc.add(UpdatePushNotificationEvent(
                                            status: value ? 1 : 0));
                                      });
                                    }));
                          },
                        ),
                        buildItem(context,
                            icon: Assets.svg.icCard.path,
                            text: "Manage Card",
                            onTap: () => Navigator.pushNamed(
                                context, Routes.managePaymentCardView)),
                        buildItem(context,
                            icon: Assets.svg.icLock.path,
                            text: "Change Password",
                            onTap: () => Navigator.pushNamed(
                                context, Routes.changePasswordView)),
                        SizedBox(
                          height: 15.h,
                        ),
                        Text(
                          "Help Center",
                          style: Theme.of(context).primaryTextTheme.titleMedium,
                        ),
                        buildItem(
                          context,
                          icon: Assets.svg.icDoc.path,
                          text: "Terms & Conditions",
                          onTap: () => Navigator.pushNamed(
                              context, Routes.termsAndPrivacyView,
                              arguments: {'is_privacy': false}),
                        ),
                        buildItem(context,
                            icon: Assets.svg.icDoc.path,
                            text: "FAQ's",
                            onTap: () =>
                                Navigator.pushNamed(context, Routes.faqView)),
                        buildItem(context,
                            icon: Assets.svg.icDoc.path,
                            text: "Refund Policy",
                            onTap: () => Navigator.pushNamed(
                                context, Routes.refundPolicyView)),
                        buildItem(
                          context,
                          icon: Assets.svg.icDoc.path,
                          text: "Privacy Policy",
                          onTap: () => Navigator.pushNamed(
                              context, Routes.termsAndPrivacyView,
                              arguments: {'is_privacy': true}),
                        ),
                        buildItem(context,
                            icon: Assets.svg.icSupport.path,
                            text: "Help & Support",
                            onTap: () => Navigator.pushNamed(
                                context, Routes.helpSupportView)),
                      ],
                    ),
                  ),
                  AppButtonWidget(
                      label: 'Logout',
                      color: AppColors.redF66D6D,
                      suffixIcon: Assets.svg.icLogout.path,
                      callback: () {
                        Util.showCustomDialog(
                            AppColors.black.withOpacity(.8),
                            context,
                            BlocConsumer<AuthBloc, AuthState>(
                                listener: (BuildContext context, state) {
                              if (state is AuthLogoutFailureState) {
                                AppSnackBar.showErrorMessage(state.message);
                              } else if (state is AuthLogoutSuccessState) {
                                context.read<DashboardBloc>().changePage(0);
                                Navigator.pushNamedAndRemoveUntil(
                                  GlobalContext.currentContext!,
                                  Routes.loginScreen,
                                  (Route<dynamic> route) => false,
                                );
                              }
                            }, builder: (BuildContext context, state) {
                              if (state is AuthLogoutLoadingState) {
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                              }
                              return CustomDialog(
                                  title: 'Logout',
                                  subtitle: 'Are you sure you want to log out?',
                                  submitText: 'Yes',
                                  onTap: () {
                                    BlocProvider.of<AuthBloc>(
                                            GlobalContext.currentContext!)
                                        .add(AuthLogoutEvent());
                                    BlocProvider.of<DashboardBloc>(
                                            GlobalContext.currentContext!)
                                        .changePage(0);
                                  });
                            }));
                      })
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildItem(context,
      {required String icon,
      required String text,
      VoidCallback? onTap,
      Widget? suffixWidget}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding:
            EdgeInsets.only(left: 20.w, top: 16.h, bottom: 16.h, right: 15.w),
        margin: EdgeInsets.symmetric(vertical: 6.h),
        decoration: BoxDecoration(
          color: AppColors.grayF3F3F3,
          borderRadius: BorderRadius.circular(18.r),
        ),
        child: Row(
          children: [
            SvgPicture.asset(icon),
            SizedBox(
              width: 14.w,
            ),
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).primaryTextTheme.headlineMedium,
              ),
            ),
            SizedBox(
              width: 10.w,
            ),
            suffixWidget ?? SizedBox.shrink()
          ],
        ),
      ),
    );
  }
}
