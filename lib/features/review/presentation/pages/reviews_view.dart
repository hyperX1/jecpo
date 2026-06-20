import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/review/data/models/review_model.dart';
import 'package:jecpoapp/features/review/domain/bloc/review_bloc/review_bloc.dart';
import 'package:jecpoapp/features/review/presentation/widgets/review_card.dart';

class ReviewsView extends StatefulWidget {
  final String productId;
  const ReviewsView({super.key, required this.productId});

  @override
  State<ReviewsView> createState() => _ReviewsViewState();
}

class _ReviewsViewState extends State<ReviewsView> {
  final PagingController<int, Reviews> _pagingController =
      PagingController(firstPageKey: 1);
  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      getIt<ReviewBloc>().add(
        FetchReviewEvent(
          page: pageKey,
          productId: widget.productId,
          pagingController: _pagingController,
        ),
      );
    });
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Reviews', bottom: false),
      body: BlocProvider(
        create: (_) => getIt<ReviewBloc>()
          ..add(FetchReviewStatsEvent(productId: widget.productId)),
        child: BlocConsumer<ReviewBloc, ReviewState>(
          listener: (context, state) {
            if (state is ReviewErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            }
          },
          builder: (context, state) {
            if (state is ReviewLoadingState) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is ReviewStatsSuccessState) {
              return SafeArea(
                child: NestedScrollView(
                  headerSliverBuilder: (context, innerBoxIsScrolled) => [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          children: [
                            Text(
                              "Overall Rating",
                              style: myTextStyle.gilroy_18wMedium.copyWith(
                                color: AppColors.dark323232,
                              ),
                            ),
                            Text(
                              state.model.reviewsAverageRating.toString(),
                              style: myTextStyle.gilroy_90wLarge.copyWith(
                                color: AppColors.dark323232,
                                height: 0,
                              ),
                            ),
                            IgnorePointer(
                              ignoring: true,
                              child: RatingBar.builder(
                                initialRating: double.parse(
                                    state.model.reviewsAverageRating.toString()),
                                minRating: 1,
                                itemSize: 30.w,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                unratedColor: AppColors.grayEFEFF4,
                                itemCount: 5,
                                itemBuilder: (context, _) => Icon(
                                  Icons.star_rounded,
                                  color: AppColors.yellowFFCC00,
                                ),
                                onRatingUpdate: (rating) {},
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              "Based on ${state.model.totalReviewCount} Reviews",
                              style: Theme.of(context).primaryTextTheme.bodyMedium,
                            ),
                            SizedBox(height: 20.h),
                            buildRatingRow(
                                "Excellent", state.model.ratingPercentage!.excellent!),
                            buildRatingRow("Good", state.model.ratingPercentage!.good!),
                            buildRatingRow(
                                "Average", state.model.ratingPercentage!.average!),
                            buildRatingRow("Poor", state.model.ratingPercentage!.poor!),
                            SizedBox(height: 10.h),
                            Divider(),
                          ],
                        ),
                      ),
                    ),
                  ],
                  body: PagedListView.separated(
                    separatorBuilder: (context,index) => Divider(),
                    pagingController: _pagingController,
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    builderDelegate: PagedChildBuilderDelegate<Reviews>(
                      itemBuilder: (context, item, index) => ReviewCard(
                        review: item,
                      ),
                      firstPageProgressIndicatorBuilder: (context) {
                        return courierShimmer();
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
              );
            }

            return SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget buildRatingRow(String label, int percentage) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).primaryTextTheme.bodyMedium),
        SizedBox(
          width: 0.6.sw,
          child: LinearProgressIndicator(
            color: AppColors.yellowFFCC00,
            backgroundColor: AppColors.grayD8D8D8,
            value: percentage / 100,
          ),
        ),
      ],
    );
  }
}
