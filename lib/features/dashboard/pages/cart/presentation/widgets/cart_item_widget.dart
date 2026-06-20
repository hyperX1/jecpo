
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';
class CartItemWidget extends StatefulWidget {
  final ValueChanged<int> onQuantityChanged;
  final Cart cart;

  const CartItemWidget({
    super.key,
    required this.cart,
    required this.onQuantityChanged,
  });

  @override
  State<CartItemWidget> createState() => _CartItemWidgetState();
}

class _CartItemWidgetState extends State<CartItemWidget> {
  late ValueNotifier<int> quantityNotifier;

  @override
  void initState() {
    super.initState();
    quantityNotifier = ValueNotifier<int>(widget.cart.productQuantity ?? 1);
  }

  @override
  void dispose() {
    quantityNotifier.dispose();
    super.dispose();
  }

  void _increaseQuantity() {
    if (widget.cart.quantity != quantityNotifier.value) {
      quantityNotifier.value++;
      widget.onQuantityChanged(quantityNotifier.value);
    }
  }

  void _decreaseQuantity() {
    if (quantityNotifier.value > 1) {
      quantityNotifier.value--;
      widget.onQuantityChanged(quantityNotifier.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.r),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: AppColors.grayF5F5F5,
        borderRadius: BorderRadius.circular(20.r),
      ),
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
              widget.cart.image ?? "",
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.cart.productName ?? "",
                  style: Theme.of(context).primaryTextTheme.headlineMedium,
                ),
                Text(
                  "Only ${widget.cart.quantity} Items in stock",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(letterSpacing: 0, color: AppColors.dark5F6C72),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$${widget.cart.price}",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Row(
                      children: [
                        ItemUpdateButton(
                          icon: Assets.svg.icSubtract.path,
                          onTap: _decreaseQuantity,
                        ),
                        SizedBox(width: 20.w),
                        ValueListenableBuilder<int>(
                          valueListenable: quantityNotifier,
                          builder: (context, quantity, _) {
                            return Text(
                              quantity.toString(),
                              style: Theme.of(context).textTheme.bodyMedium,
                            );
                          },
                        ),
                        SizedBox(width: 20.w),
                        ItemUpdateButton(
                          icon: Assets.svg.icPlus.path,
                          onTap: _increaseQuantity,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

