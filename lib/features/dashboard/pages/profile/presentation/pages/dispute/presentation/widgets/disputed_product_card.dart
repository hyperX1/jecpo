import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class DisputedProductCard extends StatelessWidget {
  final Cart entity;
  final String orderStatus;
  final String disputeStatus;
  const DisputedProductCard(
      {super.key,
      required this.entity,
      required this.orderStatus,
      required this.disputeStatus});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.maxFinite,
          padding: EdgeInsets.all(14.r),
          decoration: BoxDecoration(
              color: AppColors.grayF5F5F5,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: Colors.black)),
          child: Row(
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
                    Text(disputeStatus,
                        style: Theme.of(context)
                            .primaryTextTheme
                            .headlineSmall
                            ?.copyWith(color: AppColors.orangeC85706)),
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
                          style: Theme.of(context).primaryTextTheme.titleMedium,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5.h,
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
                                    .bodySmall
                                    ?.copyWith(
                                        color: setOrderColor(orderStatus)))
                          ]),
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    Text(
                      "Qty: ${entity.productQuantity ?? ""}",
                      style: Theme.of(context).primaryTextTheme.bodySmall,
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    if (entity.expectedDeliveryDate != null) ...[
                      RichText(
                        text: TextSpan(
                            text: "Delivery date: ",
                            style: Theme.of(context).primaryTextTheme.bodySmall,
                            children: [
                              TextSpan(
                                  text: entity.expectedDeliveryDate,
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .bodySmall
                                      ?.copyWith(color: AppColors.orangeC85706))
                            ]),
                      )
                    ]
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color setOrderColor(String status) {
    switch (status) {
      case 'delivered':
        return AppColors.green489F03;
        case 'cancelled':
        return AppColors.redDD1E26;
      default:
        return AppColors.orangeC85706;
    }
  }
}
