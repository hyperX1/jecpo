import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';

class CheckoutTotalWidget extends StatelessWidget {
  const CheckoutTotalWidget(
      {super.key, required this.cartModel, required this.checkout});
  final MyCartModel cartModel;
  final VoidCallback checkout;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 15.h),
      decoration: BoxDecoration(
          color: AppColors.grayFCFCFC,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30).r),
          border: Border(
            top: BorderSide(
              color: AppColors.gray262626.withOpacity(0.08),
            ),
          ),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.08),
                spreadRadius: 3,
                blurRadius: 10,
                offset: Offset(0, -3))
          ]),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                    text: 'Total   ',
                    style: Theme.of(context).primaryTextTheme.displayMedium,
                    children: [
                      TextSpan(
                        text: '\$${cartModel.cartTotalAfterPromo ?? cartModel.cartTotal}',
                        style: Theme.of(context).primaryTextTheme.displayLarge,
                      )
                    ]),
              ),
              Text(
                "VAT included, where applicable",
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(letterSpacing: 0, color: AppColors.dark323232),
              )
            ],
          ),
          SizedBox(
            width: 20.w,
          ),
          Expanded(
            child: AppButtonWidget(
              label:
                  'Checkout ${cartModel.cart!.isNotEmpty ? '(${cartModel.cart?.length})' : ""}',
              callback: checkout,
            ),
          ),
        ],
      ),
    );
  }
}
