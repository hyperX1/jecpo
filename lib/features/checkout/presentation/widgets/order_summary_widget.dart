import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';

class OrderSummaryWidget extends StatelessWidget {
  final MyCartModel cart;
  const OrderSummaryWidget({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: 18.w, vertical: 14.h),
      width: double.maxFinite,
      decoration: BoxDecoration(
          color: AppColors.grayF5F5F5,
          borderRadius: BorderRadius.circular(20.r)),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                "Items Total",
                style: Theme.of(context)
                    .primaryTextTheme
                    .bodySmall
                    ?.copyWith(
                    color: AppColors.dark323232),
              ),
              SizedBox(
                height: 5.h,
              ),
              // Text(
              //   "Delivery Fee",
              //   style: Theme.of(context)
              //       .primaryTextTheme
              //       .bodySmall
              //       ?.copyWith(color: AppColors.dark323232),
              // ),
              // SizedBox(
              //   height: 5.h,
              // ),
              if (cart.cartTotalAfterPromo !=
                  null) ...[
                Text(
                  "Delivery Discount",
                  style: Theme.of(context)
                      .primaryTextTheme
                      .bodySmall
                      ?.copyWith(
                      color:
                      AppColors.dark323232),
                ),
                SizedBox(
                  height: 5.h,
                ),
              ],
              Text(
                "Total Payment",
                style: Theme.of(context)
                    .primaryTextTheme
                    .headlineSmall
                    ?.copyWith(
                    color: AppColors.dark323232),
              ),
            ],
          ),
          Column(
            crossAxisAlignment:
            CrossAxisAlignment.end,
            children: [
              Text(
                "\$${cart.cartTotal}",
                style: Theme.of(context)
                    .primaryTextTheme
                    .bodySmall
                    ?.copyWith(
                    color: AppColors.dark323232),
              ),
              SizedBox(
                height: 5.h,
              ),
              // Text(
              //   "\$2.55",
              //   style: Theme.of(context)
              //       .primaryTextTheme
              //       .bodySmall
              //       ?.copyWith(color: AppColors.dark323232),
              // ),
              // SizedBox(
              //   height: 5.h,
              // ),
              if (cart.cartTotalAfterPromo !=
                  null) ...[
                Text(
                  "\$${int.parse(cart.cartTotal.toString()) - int.parse(cart.cartTotalAfterPromo!.toString())}",
                  style: Theme.of(context)
                      .primaryTextTheme
                      .bodySmall
                      ?.copyWith(
                      color:
                      AppColors.dark323232),
                ),
                SizedBox(
                  height: 5.h,
                ),
              ],
              Text(
                "\$${cart.cartTotalAfterPromo ?? cart.cartTotal}",
                style: Theme.of(context)
                    .primaryTextTheme
                    .headlineSmall
                    ?.copyWith(
                    color: AppColors.dark323232),
              ),
            ],
          )
        ],
      ),
    );
  }
}
