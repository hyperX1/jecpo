import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/my_orders/domain/bloc/my_order_bloc.dart';
import 'package:jecpoapp/widgets/dash.dart';
import 'package:jecpoapp/widgets/outline_button_widget.dart';

class OrderDetailsSheet extends StatelessWidget {
  final int orderId;
  const OrderDetailsSheet({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<MyOrderBloc>()..add(GetOrderDetailsEvent(orderId: orderId)),
      child: BlocConsumer<MyOrderBloc, MyOrderState>(
        listener: (context, state) {
          if (state is DetailsErrorState) {
            AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
          }
        },
        builder: (context, state) {
          if(state is DetailsLoadingState){
            return orderDetailShimmer();
          }else if(state is DetailsSuccessState){
            final item = state.model;
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: 5.h,
                        width: 30.w,
                        decoration: BoxDecoration(
                            color: AppColors.grayC4C4C4,
                            borderRadius: BorderRadius.circular(10.r)),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Text(
                      "Order Details",
                      style: Theme.of(context).primaryTextTheme.headlineLarge,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Text(
                      "#$orderId",
                      style: Theme.of(context)
                          .primaryTextTheme
                          .titleMedium
                          ?.copyWith(color: AppColors.primaryColor),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.createdAt ?? "",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(color: AppColors.dark323232),
                        ),
                        Text("\$${item.totalAmount ?? 0}",style: Theme.of(context).primaryTextTheme.headlineLarge?.copyWith(color: AppColors.dark323232),),
                      ],
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    ListView.separated(
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => SizedBox(height: 15),
                      itemCount: item.orderHistory!.length,
                      itemBuilder: (context, index) {
                        final data = item.orderHistory![index];
                        final isLastItem = index == item.orderHistory!.length - 1;
                        final isOrangeStatus = [
                          'pending',
                          'order_confirmed',
                          'shipped',
                          'refunded',
                          'on_hold',
                          'cancelled',
                          'pick_up',
                          'packaging',
                          'on_the_road',
                        ].contains(data.orderStatusId?.toLowerCase());
                        final isGreenStatus = [
                          'completed',
                          'delivered',
                        ].contains(data.orderStatusId?.toLowerCase());

                        return IntrinsicHeight(
                          child: Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 4.h),
                                child: Column(
                                  children: [
                                    CircleAvatar(
                                      radius: 5.r,
                                      backgroundColor: isOrangeStatus
                                          ? AppColors.orangeED5C3C
                                          : isGreenStatus
                                          ? AppColors.green489F03
                                          : AppColors.grayDFDFDF,
                                    ),
                                    if (!isLastItem)
                                      DashedVerticalLine(margin: EdgeInsets.only(top: 10),)
                                  ],
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      data.orderStatusId!.capitalizeFirstWord,
                                      style: Theme.of(context).primaryTextTheme.titleSmall,
                                    ),
                                    if (data.address != null && data.address!.isNotEmpty) ...[
                                      SizedBox(height: 5.h),
                                      buildRow(
                                        context,
                                        icon: Assets.svg.icLocation.path,
                                        text: data.address ?? "",
                                        isTextSmall: true,
                                      ),
                                    ],
                                    if (data.fromAddress != null && data.fromAddress!.isNotEmpty) ...[
                                      SizedBox(height: 10.h),
                                      buildRow(
                                        context,
                                        icon: Assets.svg.icWarehouse.path,
                                        text: data.fromAddress ?? "",
                                        isTextSmall: false,
                                      ),
                                    ],
                                    SizedBox(height: 10.h),
                                    buildRow(
                                      context,
                                      icon: Assets.svg.icCalendar.path,
                                      text: data.createdAt ?? "",
                                      isTextSmall: false,
                                    ),
                                    if (data.name != null && data.name!.isNotEmpty) ...[
                                      SizedBox(height: 10.h),
                                      buildRow(
                                        context,
                                        icon: Assets.svg.icColoredAvatar.path,
                                        text: data.name ?? "",
                                        isTextSmall: false,
                                      ),
                                    ],
                                    if (data.phone != null && data.phone!.isNotEmpty) ...[
                                      SizedBox(height: 10.h),
                                      buildRow(
                                        context,
                                        icon: Assets.svg.icCall.path,
                                        text: data.phone ?? "",
                                        isTextSmall: true,
                                      ),
                                    ],
                                    if (data.deliveryAddress != null &&
                                        data.deliveryAddress!.isNotEmpty) ...[
                                      SizedBox(height: 10.h),
                                      buildRow(
                                        context,
                                        icon: Assets.svg.icLocation.path,
                                        text: data.deliveryAddress ?? "",
                                        isTextSmall: true,
                                      ),
                                    ],
                                    if (data.expectedDelivery != null &&
                                        data.expectedDelivery!.isNotEmpty) ...[
                                      SizedBox(height: 10.h),
                                      buildRow(
                                        context,
                                        icon: Assets.svg.icCalendar.path,
                                        text: data.expectedDelivery ?? "",
                                        isTextSmall: false,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    // SizedBox(
                    //   height: 20.h,
                    // ),
                    // OutlineButtonWidget(
                    //   onPressed: () => Navigator.pop(context),
                    //   text: 'Order Complete',
                    //   textColor: AppColors.primaryColor,
                    //   borderColor: AppColors.primaryColor,
                    // ),
                  ],
                ),
              ),
            );
          }else{
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }

  Widget buildRow(BuildContext context,
      {required String icon, required String text, required bool isTextSmall}) {
    return Row(
      children: [
        SizedBox(height: 16.h, width: 16.w, child: SvgPicture.asset(icon)),
        SizedBox(
          width: 10.w,
        ),
        Text(
          text,
          style: isTextSmall
              ? Theme.of(context)
                  .primaryTextTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.dark565656)
              : Theme.of(context)
                  .primaryTextTheme
                  .headlineSmall
                  ?.copyWith(color: AppColors.dark323232),
        )
      ],
    );
  }
}
