import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/domain/bloc/dahboard_bloc.dart';
import 'package:jecpoapp/features/product_detail/data/models/product_detail_model.dart';
import 'package:jecpoapp/features/product_detail/domain/bloc/product_detail_bloc.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class ProductDetailView extends StatefulWidget {
  final int id;
  const ProductDetailView({super.key, required this.id});

  @override
  State<ProductDetailView> createState() => _ProductDetailViewState();
}

class _ProductDetailViewState extends State<ProductDetailView> {
  final ValueNotifier<int> _quantityNotifier = ValueNotifier(1);

  ProductDetailModel? _productDetail;

  @override
  void dispose() {
    _quantityNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          bottom: false,
          actions: InkWell(
            onTap: () {
              context.read<DashboardBloc>().changePage(2);
              GlobalContext.currentState?.pushNamedAndRemoveUntil(
                Routes.dashboard,
                (route) => false,
              );
            },
            child: SvgPicture.asset(Assets.svg.icCartOutlined.path),
          ),
        ),
        body: BlocProvider(
          create: (context) =>
              getIt<ProductDetailBloc>()..add(GetProductDetails(id: widget.id)),
          child: BlocConsumer<ProductDetailBloc, ProductDetailState>(
            listener: (context, state) {
              if (state is ProductDetailErrorState) {
                AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
              } else if (state is FavouriteErrorState) {
                AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
              }
            },
            builder: (context, state) {
              final bloc = context.read<ProductDetailBloc>();
              if (state is ProductDetailLoadingState) {
                return productDetailShimmer();
              } else if (state is ProductDetailSuccessState) {
                _productDetail = state.productDetail;
              } else if (state is FavouriteSuccessState &&
                  _productDetail != null) {
                _productDetail = _productDetail?.copyWith(
                  isFavorite: state.isFavourite,
                );
              }
              return _productDetail != null
                  ? Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.symmetric(horizontal: 14.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      height: 170.h,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(18).r,
                                      ),
                                      child: CustomImagePreview(
                                        _productDetail?.images?.first ?? '',
                                        fit: BoxFit.scaleDown,
                                      ),
                                    ),
                                    Positioned(
                                      right: 8.r,
                                      bottom: 10.r,
                                      child: InkWell(
                                        onTap: () {
                                          if (_productDetail?.isFavorite ==
                                              true) {
                                            bloc.add(RemoveProductFavourite(
                                                id: widget.id));
                                          } else {
                                            bloc.add(AddProductFavourite(
                                                id: widget.id));
                                          }
                                        },
                                        child: Container(
                                          width: 40.r,
                                          height: 40.r,
                                          decoration: BoxDecoration(
                                              color: AppColors.grayF6F6F6,
                                              borderRadius:
                                                  BorderRadius.circular(10.r)),
                                          child: Icon(
                                              size: 20.sp,
                                              (_productDetail?.isFavorite ??
                                                      false)
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              color: AppColors.redDD1E26),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                ///User Details
                                Align(
                                  alignment: Alignment.center,
                                  child: Container(
                                    padding: EdgeInsets.fromLTRB(
                                        10.w, 10.h, 20.w, 10.h),
                                    width: 200.w,
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(40.r),
                                        boxShadow: [
                                          BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.2),
                                              blurRadius: 10,
                                              spreadRadius: 5)
                                        ]),
                                    child: Row(
                                      children: [
                                        CustomImagePreview(
                                          size: 40.r,
                                          _productDetail?.vendorImage ?? "",
                                          isCircular: true,
                                        ),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                _productDetail?.vendorName ?? "",
                                                style: Theme.of(context)
                                                    .primaryTextTheme
                                                    .titleMedium,
                                              ),
                                              Text(
                                                _productDetail?.userType?.capitalizeFirstWord ?? "",
                                                style: Theme.of(context)
                                                    .primaryTextTheme
                                                    .displaySmall,
                                              )
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        InkWell(
                                            onTap: () {
                                              Map<String, dynamic> arguments = {
                                                'userId': _productDetail?.vendorId,
                                                'userName': _productDetail?.vendorName,
                                                'userImage': _productDetail?.vendorImage,
                                                'chatId' : _productDetail?.chatId,
                                                'userType' : _productDetail?.userType,
                                                'isMessageScreenRegistered' : false
                                              };
                                              Navigator.pushNamed(
                                                  context, Routes.chatView,
                                                  arguments: arguments);
                                            },
                                            child: SvgPicture.asset(
                                                Assets.svg.icChat.path))
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 30.h,
                                ),

                                ///Product Title and price
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      _productDetail?.title ?? "",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .labelMedium,
                                    )),
                                    SizedBox(
                                      width: 30.w,
                                    ),
                                    Text(
                                      '\$${_productDetail?.discountedPrice ?? _productDetail?.price}',
                                      style: myTextStyle.gilroy_28wLarge,
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),

                                ///Reviews Section
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Quick Overview",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .labelSmall,
                                    ),
                                    if (_productDetail?.reviews != null &&
                                        _productDetail!
                                            .reviews!.isNotEmpty) ...[
                                      InkWell(
                                        onTap: () => Navigator.pushNamed(
                                            context, Routes.reviewView,
                                            arguments: {
                                              'product_id':
                                                  _productDetail?.id.toString()
                                            }),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              "Reviews",
                                              style: Theme.of(context)
                                                  .primaryTextTheme
                                                  .headlineMedium
                                                  ?.copyWith(
                                                      color:
                                                          AppColors.dark565656),
                                            ),
                                            Row(
                                              children: [
                                                IgnorePointer(
                                                  ignoring: true,
                                                  child: RatingBar.builder(
                                                    initialRating: double.parse(
                                                        _productDetail!
                                                            .averageRating!),
                                                    minRating: 1,
                                                    itemSize: 20.w,
                                                    direction: Axis.horizontal,
                                                    allowHalfRating: true,
                                                    itemCount: 5,
                                                    itemBuilder: (context, _) =>
                                                        Icon(
                                                      Icons.star_rounded,
                                                      color: AppColors.yellow,
                                                    ),
                                                    onRatingUpdate: (rating) {},
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 3.w,
                                                ),
                                                Text(
                                                  _productDetail!
                                                      .reviews!.length
                                                      .toString(),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodySmall
                                                      ?.copyWith(
                                                          color: AppColors
                                                              .blue77878F),
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                      )
                                    ]
                                  ],
                                ),
                                Divider(),
                                SizedBox(
                                  height: 15.h,
                                ),
                                Text(
                                  _productDetail?.description ?? "",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                          color: AppColors.dark565656,
                                          letterSpacing: 0),
                                ),
                                SizedBox(
                                  height: 25.h,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Category",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .headlineSmall
                                          ?.copyWith(
                                              color: AppColors.gray686868),
                                    ),
                                    Text(
                                      "Accessories",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .labelSmall,
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Divider(),
                                SizedBox(
                                  height: 15.h,
                                ),
                                Text(
                                  "Secured and Trusted checkout with",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                          letterSpacing: 0,
                                          color: AppColors.dark565656),
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Row(
                                  children: [
                                    buildImage(Assets.images.imgVisa.path),
                                    buildImage(Assets.images.imgAmex.path),
                                    buildImage(
                                        Assets.images.imgMastercard.path),
                                    buildImage(Assets.images.imgDiscover.path),
                                    buildImage(Assets.images.imgPaypal.path),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        SafeArea(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 14.w, vertical: 5.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Quantity",
                                  style: Theme.of(context)
                                      .primaryTextTheme
                                      .labelSmall,
                                ),
                                Row(
                                  children: [
                                    ValueListenableBuilder(
                                        valueListenable: _quantityNotifier,
                                        builder: (context, quantity, child) {
                                          return Row(
                                            children: [
                                              ItemUpdateButton(
                                                icon:
                                                    Assets.svg.icSubtract.path,
                                                onTap: () {
                                                  if (quantity > 1) {
                                                    _quantityNotifier.value =
                                                        quantity - 1;
                                                  }
                                                },
                                              ),
                                              SizedBox(
                                                width: 15.w,
                                              ),
                                              Text(
                                                quantity.toString(),
                                              ),
                                              SizedBox(
                                                width: 15.w,
                                              ),
                                              ItemUpdateButton(
                                                icon: Assets.svg.icPlus.path,
                                                onTap: () {
                                                  if (quantity !=
                                                      _productDetail
                                                          ?.quantity) {
                                                    _quantityNotifier.value =
                                                        _quantityNotifier
                                                                .value +
                                                            1;
                                                  }
                                                },
                                              ),
                                              SizedBox(
                                                width: 15.w,
                                              ),
                                            ],
                                          );
                                        }),
                                    Expanded(
                                      child: BlocListener<ProductDetailBloc,
                                          ProductDetailState>(
                                        listener: (context, state) {
                                          if (state is AddCartSuccessState) {
                                            AppSnackBar.showMessage(
                                                state.message);
                                            context
                                                .read<DashboardBloc>()
                                                .changePage(2);
                                            GlobalContext.currentState
                                                ?.pushNamedAndRemoveUntil(
                                              Routes.dashboard,
                                              (route) => false,
                                            );
                                          } else if (state
                                              is AddCartErrorState) {
                                            AppSnackBar.showErrorMessage(
                                                state.failure?.message ??
                                                    'Error');
                                          }
                                        },
                                        child: AppButtonWidget(
                                            label: 'Add to cart',
                                            isLoading:
                                                state is AddCartLoadingState,
                                            callback: () {
                                              bloc.add(AddProductInCart(
                                                  id: _productDetail!.id!,
                                                  quantity:
                                                      _quantityNotifier.value));
                                            }),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink();
            },
          ),
        ));
  }

  Widget buildImage(String path) {
    return Padding(
      padding: const EdgeInsets.only(right: 5).r,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.r),
            border: Border.all(
              color: Colors.grey.shade400,
            )),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(5.r),
            child: Image.asset(
              path,
              height: 24.h,
              fit: BoxFit.cover,
            )),
      ),
    );
  }
}
