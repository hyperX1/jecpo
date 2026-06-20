import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/product_model.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class ProductListTile extends StatelessWidget {
  final ProductItem product;
  final VoidCallback onTapFavourite;

  const ProductListTile({
    super.key,
    required this.product, required this.onTapFavourite
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>Navigator.pushNamed(context, Routes.productDetailScreen,
          arguments: {'id': product.id}),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18.0).r,
          border:
              Border.all(width: 1, color: AppColors.dark565656.withOpacity(0.1)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18.0).r,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    height: 170.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18).r,
                      color: Colors.white,
                    ),
                    child: CustomImagePreview(product.image!.isNotEmpty ? product.image!.first : '',fit: BoxFit.scaleDown,),
                  ),
                  if (product.isSpecial ?? false) ...[
                    Positioned(
                        left: 8.r,
                        top: 10.r,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(
                              color: AppColors.blue0036C9,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12.r),
                                topRight: Radius.circular(12.r),
                                bottomRight: Radius.circular(12.r),
                              )),
                          child: Center(
                            child: Text(
                              "SPECIAL\nOFFER",
                              style: myTextStyle.gilroyWhiteStyle.copyWith(
                                  fontSize: 8.sp,
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                    ),
                  ],
                  Positioned(
                    right: 8.r,
                    top: 10.r,
                    child: ClipOval(
                      child: Material(
                        color: Colors.grey.shade200,
                        child: InkWell(
                          onTap: onTapFavourite,
                          child: SizedBox(
                            width: 30.r,
                            height: 30.r,
                            child: Icon(
                              size: 16.sp,
                              product.isFavorite ?? false
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: product.isFavorite ?? false
                                  ? Colors.red
                                  : Colors.red,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Cart button
                  Positioned(
                    right: 0.r,
                    bottom: 0.r,
                    child: Container(
                      padding: EdgeInsets.all(10).r,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(18).r,
                          bottomRight: Radius.circular(18).r,
                        ),
                      ),
                      child: SvgPicture.asset(Assets.svg.icCartPlus.path),
                    ),
                  ),
                ],
              ),
              // Title
              Padding(
                padding: EdgeInsets.only(top: 8.w, left: 8, right: 5).r,
                child: Text(
                  product.title?.trim() ?? 'No Title',
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              // Description
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w).r,
                child: Text(
                  product.description ?? 'No Description',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 8.sp, color: AppColors.dark565656),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Spacer(),
              // Price and Rating
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2).r,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 2.5).r,
                          child: Text(
                            "\$${product.discountedPrice ?? product.price}",
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ),
                        if (product.discountedPrice != null) ...[
                          SizedBox(
                            width: 5.w,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 2.5).r,
                            child: Text(
                              "\$${product.price}",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                      color: AppColors.grayB8B7B7,
                                      decoration: TextDecoration.lineThrough,
                                      decorationColor: AppColors.grayB8B7B7),
                            ),
                          ),
                        ]
                      ],
                    ),
                    // Rating
                    Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 4.h, horizontal: 6.w),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(Radius.circular(8).r)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(Assets.svg.icStar.path),
                          SizedBox(width: 4.r),
                          Text(
                            "${product.averageRating ?? 0.0}",
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
