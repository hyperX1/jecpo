import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/presentation/widgets/product_list_tile.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/banner_model.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/categories_model.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/product_model.dart';
import 'package:jecpoapp/features/dashboard/pages/home/domain/bloc/banner_bloc/banner_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/home/domain/bloc/categories_bloc/home_categories_bloc.dart';
import 'package:jecpoapp/features/dashboard/pages/home/domain/bloc/products_bloc/home_product_bloc.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class HomeView extends StatefulWidget {
  const HomeView(
      {super.key, required this.onCartTapped, required this.onSearchTapped});
  final VoidCallback onCartTapped;
  final VoidCallback onSearchTapped;
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ValueNotifier<int> _currentPageNotifier = ValueNotifier(0);
  ProductModel? _productModel;
  List<BannerModel> _bannerList = [];
  @override
  void dispose() {
    _currentPageNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawerEnableOpenDragGesture: false,
      appBar: CustomAppBar(
        bottom: false,
        centerTitle: false,
        leadingWidth: 0,
        showBackButton: false,
        title: 'Welcome to JECPO',
        actions: Row(
          children: [
            InkWell(
                onTap: () => Navigator.pushNamed(context, Routes.messagesView),
                child: SvgPicture.asset(Assets.svg.icChat.path)),
            SizedBox(
              width: 12.w,
            ),
            InkWell(
              onTap: widget.onCartTapped,
              child: SvgPicture.asset(Assets.svg.icCartOutlined.path),
            ),
            SizedBox(
              width: 12.w,
            ),
            InkWell(
              onTap: () =>
                  Navigator.pushNamed(context, Routes.notificationView),
              child: SvgPicture.asset(Assets.svg.icBellOutlined.path),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SearchTextField(
            prefix: Assets.svg.icSearchMagnifier.path,
            firstSuffix: Assets.svg.icFilter.path,
            hintText: 'Search Products',
            readOnly: true,
            onTap: widget.onSearchTapped,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Column(
                children: [
                  BlocProvider(
                    create: (context) =>
                        getIt<BannerBloc>()..add(GetBannersEvent()),
                    child: BlocConsumer<BannerBloc, BannerState>(
                      listener: (context, state) {
                        if (state is BannerErrorState) {
                          AppSnackBar.showErrorMessage(
                              state.failure?.message ?? 'Error');
                        }
                      },
                      builder: (context, state) {
                        if (state is BannerLoadingState) {
                          return boxShimmer(
                            height: 150,
                            width: double.maxFinite
                          );
                        } else if (state is BannerSuccessState) {
                          _bannerList = state.bannersList;
                        }
                        return _bannerList.isNotEmpty &&
                                _bannerList.any((e) =>
                                    e.shortCode == 'slider' &&
                                    e.images != null &&
                                    e.images!.isNotEmpty)
                            ? Column(
                                children: [
                                  CarouselSlider.builder(
                                    options: CarouselOptions(
                                      height: 150,
                                      aspectRatio: 16 / 9,
                                      viewportFraction: 0.9,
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
                                      onPageChanged: (value, _) {
                                        _currentPageNotifier.value = value;
                                      },
                                    ),
                                    itemCount: _bannerList
                                        .firstWhere((e) =>
                                            e.shortCode == 'slider' &&
                                            e.images != null &&
                                            e.images!.isNotEmpty)
                                        .images!
                                        .length,
                                    itemBuilder: (BuildContext context,
                                        int itemIndex, int pageViewIndex) {
                                      final homePageItems = _bannerList
                                          .firstWhere((e) =>
                                              e.shortCode == 'slider' &&
                                              e.images != null &&
                                              e.images!.isNotEmpty)
                                          .images;

                                      final item = homePageItems![itemIndex];
                                      return Image.network(
                                        item,
                                        fit: BoxFit.fill,
                                      );
                                    },
                                  ),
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
                                          count: _bannerList
                                              .firstWhere((e) =>
                                                  e.shortCode == 'slider' &&
                                                  e.images != null &&
                                                  e.images!.isNotEmpty)
                                              .images!
                                              .length,
                                          effect: ExpandingDotsEffect(
                                              dotHeight: 4.h,
                                              dotWidth: 6.w,
                                              spacing: 2,
                                              activeDotColor:
                                                  AppColors.blue3CA0D9,
                                              dotColor: AppColors.grayD9D9D9),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              )
                            : const SizedBox.shrink();
                      },
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  BlocProvider(
                    create: (context) =>
                        getIt<HomeCategoriesBloc>()..add(GetCategoriesEvent()),
                    child:
                        BlocConsumer<HomeCategoriesBloc, HomeCategoriesState>(
                      listener: (context, state) {
                        if (state is HomeErrorState) {
                          AppSnackBar.showErrorMessage(
                              state.failure?.message ?? 'Error');
                        }
                      },
                      builder: (context, state) {
                        if (state is HomeLoadingState) {
                          return categoriesItemShimmer();
                        } else if (state is HomeSuccessState) {
                          final categories = state.categories;
                          return Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.pushNamed(
                                      context, Routes.categoryView, arguments: {
                                    'categories_list': categories
                                  });
                                },
                                child: Container(
                                    alignment: Alignment.centerRight,
                                    padding: EdgeInsets.only(right: 10.w),
                                    child: Text(
                                      "See all",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                              color: AppColors.dark565656),
                                    )),
                              ),
                              SizedBox(
                                height: 80.h,
                                child: ListView.separated(
                                  separatorBuilder: (context, index) =>
                                      SizedBox(
                                    width: 20.w,
                                  ),
                                  itemCount: categories.length,
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 10.w),
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemBuilder: (context, index) {
                                    Categories item = categories[index];
                                    return InkWell(
                                      onTap: () {
                                        Navigator.pushNamed(
                                            context, Routes.categoryView,
                                            arguments: {
                                              'id': item.id,
                                              'categories_list': categories
                                            });
                                      },
                                      child: SizedBox(
                                        child: Column(
                                          children: [
                                            Container(
                                              height: 56.h,
                                              width: 56.w,
                                              padding: EdgeInsets.all(20),
                                              decoration: BoxDecoration(
                                                color: AppColors.grayF5F5F5,
                                                borderRadius:
                                                    BorderRadius.circular(18.r),
                                              ),
                                              child: CustomImagePreview(
                                                item.icon ?? "",
                                                color: AppColors.primaryColor,
                                              ),
                                            ),
                                            SizedBox(
                                              height: 5.h,
                                            ),
                                            Text(
                                              item.title?.firstWord ?? "",
                                              textAlign: TextAlign.center,
                                              style: myTextStyle.inter_12wSmall,
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Divider(
                    color: AppColors.grayEDEDED,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: BlocProvider(
                      create: (context) =>
                          getIt<HomeProductBloc>()..add(BestProductsEvent()),
                      child: BlocConsumer<HomeProductBloc, HomeProductState>(
                        listener: (context, state) {
                          if (state is HomeBestProductErrorState) {
                            AppSnackBar.showErrorMessage(
                                state.failure?.message ?? 'Error');
                          }
                          if (state is FavouriteErrorState) {
                            AppSnackBar.showErrorMessage(
                                state.failure?.message ?? 'Error');
                          } else if (state is FavouriteSuccessState) {
                            final productId = state.productId;
                            final isFavourite = state.isFavourite;

                            // Update the best-selling products
                            _productModel?.bestSelling?.forEach((product) {
                              if (product.id == productId) {
                                product.isFavorite = isFavourite;
                              }
                            });

                            // Update the featured products
                            _productModel?.featuredProducts?.forEach((product) {
                              if (product.id == productId) {
                                product.isFavorite = isFavourite;
                              }
                            });

                            // Update the special products
                            _productModel?.specialProducts?.forEach((product) {
                              if (product.id == productId) {
                                product.isFavorite = isFavourite;
                              }
                            });
                          } else if (state is HomeBestProductSuccessState) {
                            _productModel = state.products;
                          }
                        },
                        builder: (context, state) {
                          final bloc = context.read<HomeProductBloc>();
                          if (state is HomeBestProductLoadingState) {
                            return productGridShimmer();
                          }
                          return _productModel != null
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Best selling in our store",
                                          style: Theme.of(context)
                                              .primaryTextTheme
                                              .titleMedium,
                                        ),
                                        Text(
                                          "See all",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                  color: AppColors.dark565656),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5.h,
                                    ),
                                    GridView.builder(
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 2,
                                              crossAxisSpacing: 8.0.r,
                                              mainAxisSpacing: 18.0.r,
                                              mainAxisExtent: 250.h
                                              //childAspectRatio: aspectRatio,
                                              ),
                                      itemCount:
                                          _productModel?.bestSelling!.length,
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        final item =
                                            _productModel!.bestSelling![index];
                                        return ProductListTile(
                                          product: item,
                                          onTapFavourite: () {
                                            if (item.isFavorite == true) {
                                              bloc.add(
                                                  RemoveFavEvent(id: item.id!));
                                            } else {
                                              bloc.add(
                                                  AddFavEvent(id: item.id!));
                                            }
                                          },
                                        );
                                      },
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Divider(
                                      color: AppColors.grayEDEDED,
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Text(
                                      "Featured Products",
                                      style: Theme.of(context)
                                          .primaryTextTheme
                                          .titleMedium,
                                    ),
                                    SizedBox(
                                      height: 5.h,
                                    ),
                                    GridView.builder(
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 2,
                                              crossAxisSpacing: 8.0.r,
                                              mainAxisSpacing: 18.0.r,
                                              mainAxisExtent: 250.h
                                              //childAspectRatio: aspectRatio,
                                              ),
                                      itemCount: _productModel
                                          ?.featuredProducts!.length,
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        final item = _productModel!
                                            .featuredProducts![index];
                                        return ProductListTile(
                                          product: item,
                                          onTapFavourite: () {
                                            if (item.isFavorite == true) {
                                              bloc.add(
                                                  RemoveFavEvent(id: item.id!));
                                            } else {
                                              bloc.add(
                                                  AddFavEvent(id: item.id!));
                                            }
                                          },
                                        );
                                      },
                                    ),

                                    /*   ProductDataWidget(
                                      products:
                                          _productModel?.featuredProducts ?? [],
                                      physics: NeverScrollableScrollPhysics(),
                                      onTapFavourite: () {
                                        for (var i in _productModel
                                                ?.featuredProducts ??
                                            []) {
                                          if (i.isFavorite == true) {
                                            getIt<HomeProductBloc>()
                                                .add(RemoveFavEvent(id: i.id!));
                                          } else {
                                            getIt<HomeProductBloc>()
                                                .add(AddFavEvent(id: i.id!));
                                          }
                                        }
                                      },
                                    ),*/
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    _bannerList.isNotEmpty &&
                                            _bannerList.any((e) =>
                                                e.shortCode == 'sale_banner' &&
                                                e.images != null &&
                                                e.images!.isNotEmpty)
                                        ? Container(
                                      height: 85.h,
                                            width: double.maxFinite,
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 16.w,
                                                vertical: 12.h),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                  _bannerList
                                                      .firstWhere((e) =>
                                                          e.shortCode ==
                                                              'sale_banner' &&
                                                          e.images !=
                                                              null &&
                                                          e.images!
                                                              .isNotEmpty)
                                                      .images!.first,
                                                ),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
/*
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "SALE",
                                                        style: myTextStyle
                                                            .gilroyWhiteStyle
                                                            .copyWith(
                                                          fontSize: 10,
                                                          fontStyle:
                                                              FontStyle.italic,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      SizedBox(height: 5.h),
                                                      Text(
                                                        "SPECIAL OFFER Final Year",
                                                        style: myTextStyle
                                                            .gilroyWhiteStyle
                                                            .copyWith(
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                      SizedBox(height: 5.h),
                                                      Text(
                                                        "Free shopping for any order \$100 and many promotions for you",
                                                        style: myTextStyle
                                                            .gilroyWhiteStyle
                                                            .copyWith(
                                                          fontSize: 10,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                AppButtonWidget(
                                                  width: 90.w,
                                                  height: 35.h,
                                                  radius: 8.r,
                                                  color: AppColors.grayFCFCFC,
                                                  textStyle: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall
                                                      ?.copyWith(
                                                        color:
                                                            AppColors.redDD1E26,
                                                        letterSpacing: 0,
                                                      ),
                                                  label: 'Shop Now',
                                                  callback: () {},
                                                ),
                                              ],
                                            ),
*/
                                          )
                                        : const SizedBox.shrink(),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    GridView.builder(
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 2,
                                              crossAxisSpacing: 8.0.r,
                                              mainAxisSpacing: 18.0.r,
                                              mainAxisExtent: 250.h
                                              //childAspectRatio: aspectRatio,
                                              ),
                                      itemCount: _productModel
                                          ?.specialProducts!.length,
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        final item = _productModel!
                                            .specialProducts![index];
                                        return ProductListTile(
                                          product: item,
                                          onTapFavourite: () {
                                            if (item.isFavorite == true) {
                                              bloc.add(
                                                  RemoveFavEvent(id: item.id!));
                                            } else {
                                              bloc.add(
                                                  AddFavEvent(id: item.id!));
                                            }
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                )
                              : const SizedBox.shrink();
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
