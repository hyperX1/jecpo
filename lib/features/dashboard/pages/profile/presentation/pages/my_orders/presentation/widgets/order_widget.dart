import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class OrderWidget extends StatelessWidget {
  final Cart entity;
  final VoidCallback? onPressed;
  final VoidCallback? onPressDispute;
  final String orderStatus;
  final bool isDispute;
  const OrderWidget(
      {super.key,
      required this.entity,
      this.onPressed,
      this.onPressDispute,
      required this.orderStatus, this.isDispute = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.grayF5F5F5,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 100.h,
                width: 100.w,
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                decoration: BoxDecoration(
                  color: AppColors.grayEFEFEF,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: CustomImagePreview(entity.image ?? ''),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            entity.productName ?? "",
                            style: Theme.of(context)
                                .primaryTextTheme
                                .titleMedium
                                ?.copyWith(height: 1),
                          ),
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        Text(
                          "\$${entity.price ?? 0}",
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleMedium
                              ?.copyWith(color: AppColors.primaryColor),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    RichText(
                      text: TextSpan(
                          text: "Order Status: ",
                          style: Theme.of(context).primaryTextTheme.bodySmall,
                          children: [
                            TextSpan(
                              text: orderStatus.capitalizeFirstWord,
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    color: setOrderColor(orderStatus),
                                  ),
                            )
                          ]),
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Qty: ${entity.quantity ?? ""}",
                          style: Theme.of(context).primaryTextTheme.bodySmall,
                        ),
                        Visibility(
                          visible: orderStatus == 'delivered',
                          child: Visibility(
                            visible: isDispute,
                            child: InkWell(
                              onTap: onPressDispute,
                              child: Text(
                                'Dispute',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: AppColors.primaryColor,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    orderStatus != 'delivered'
                        ? RichText(
                            text: TextSpan(
                                text: "Delivery date: ",
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .bodySmall,
                                children: [
                                  TextSpan(
                                      text: entity.expectedDeliveryDate,
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .bodySmall
                                          ?.copyWith(
                                              color: AppColors.orangeC85706))
                                ]),
                          )
                        : Visibility(
                            visible: onPressed != null,
                            child: AppButtonWidget(
                                height: 25.h,
                                textStyle: Theme.of(context)
                                    .primaryTextTheme
                                    .headlineSmall
                                    ?.copyWith(color: Colors.white),
                                label: 'Write a review',
                                callback: onPressed),
                          ),
                  ],
                ),
              ),
            ],
          ),
          if (orderStatus != 'delivered') ...[
            SizedBox(
              height: 10.h,
            ),
            AppButtonWidget(
                height: 35.h,
                label: 'Order Details',
                textStyle: Theme.of(context)
                    .primaryTextTheme
                    .headlineSmall
                    ?.copyWith(color: Colors.white),
                callback: onPressed)
          ]
        ],
      ),
    );
  }

  Color setOrderColor(String status) {
    switch (status) {
      case 'delivered':
        return AppColors.green489F03;
      case 'completed':
        return AppColors.green489F03;
      case 'cancelled':
        return AppColors.redDD1E26;
      default:
        return AppColors.orangeC85706;
    }
  }
}
