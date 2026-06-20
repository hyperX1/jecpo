import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class ProductItemWidget extends StatelessWidget {
  final Cart cart;
  const ProductItemWidget(
      {super.key,required this.cart});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.r),
      width: double.maxFinite,
      decoration: BoxDecoration(
          color: AppColors.grayF5F5F5, borderRadius: BorderRadius.circular(20.r)),
      child: Row(
        children: [
          Container(
            width: 100.w,
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
            decoration: BoxDecoration(
              color: AppColors.grayEFEFEF,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: CustomImagePreview(
              cart.image ?? "",
            ),
          ),
          SizedBox(
            width: 10.w,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cart.productName ?? "",
                  style: Theme.of(context).primaryTextTheme.headlineMedium,
                ),
                SizedBox(height: 5.h,),
                Text(
                  "Only ${cart.quantity} Items in stock",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.gray828282),
                ),
                SizedBox(height: 5.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$${cart.price}",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text("Qty: ${cart.productQuantity}",style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.dark565656),)
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}