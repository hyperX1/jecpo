import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/best_product_model.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/presentation/widgets/product_list_tile.dart';
import 'package:jecpoapp/features/dashboard/pages/search/domain/bloc/search_bloc.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final PagingController<int, BestProductModel> _pagingController =
      PagingController(firstPageKey: 1);
  final _searchController = TextEditingController();

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      myListener(pageKey);
    });
    super.initState();
  }

  void myListener(int pageKey) {
    getIt<SearchBloc>().add(
      FetchProductsEvent(
        page: pageKey,
        query: _searchController.text,
        pagingController: _pagingController,
      ),
    );
  }

  @override
  void dispose() {
    _pagingController.removePageRequestListener((pageKey) {
      myListener(pageKey);
    });
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Search',
        showBackButton: false,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: BlocProvider(
          create: (context) => getIt<SearchBloc>(),
          child: BlocConsumer<SearchBloc, SearchState>(
            listener: (context, state) {
              if (state is AllProductErrorState) {
                AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
              } else if (state is FavErrorState) {
                AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  SearchTextField(
                    controller: _searchController,
                    prefix: Assets.svg.icSearchMagnifier.path,
                    firstSuffix: Assets.svg.icFilter.path,
                    hintText: 'Search',
                    withDebounce: true,
                    onChanged: (value) {
                      _pagingController.refresh();
                    },
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Expanded(
                    child: PagedGridView(
                      pagingController: _pagingController,
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      cacheExtent: 2,
                      showNewPageErrorIndicatorAsGridChild: false,
                      showNewPageProgressIndicatorAsGridChild: false,
                      showNoMoreItemsIndicatorAsGridChild: false,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 20,
                              mainAxisExtent: 250),
                      builderDelegate:
                          PagedChildBuilderDelegate<BestProductModel>(
                        itemBuilder: (context, item, index) {
                          return BlocBuilder<SearchBloc, SearchState>(
                            builder: (context, state) {
                              if (state is FavSuccessState) {
                                item = item.copyWith(
                                    isFavorite: state.isFavourite);
                              }
                              return ProductListTile(
                                product: item,
                                onTapFavourite: () {
                                  final itemIndex =
                                      _pagingController.itemList?.indexOf(item);
                                  if (itemIndex != null && itemIndex != -1) {
                                    final updatedItem = item.copyWith(
                                        isFavorite: !item.isFavorite!);
                                    _pagingController.itemList?[itemIndex] =
                                        updatedItem;
                                    _pagingController.notifyListeners();
                                  }
                                  if (item.isFavorite == true) {
                                    getIt<SearchBloc>()
                                        .add(RemoveFavourite(id: item.id!));
                                  } else {
                                    getIt<SearchBloc>()
                                        .add(AddFavourite(id: item.id!));
                                  }
                                },
                              );
                            },
                          );
                        },
                        noItemsFoundIndicatorBuilder: (context) => const Center(
                          child: Text('No Products Found!'),
                        ),
                        firstPageProgressIndicatorBuilder: (context) {
                          return productGridShimmer();
                        },
                        newPageProgressIndicatorBuilder: (context) => Padding(
                          padding: EdgeInsets.all(5),
                          child: Center(
                            child: SizedBox(
                              width: 15.0,
                              height: 15.0,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.0,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
