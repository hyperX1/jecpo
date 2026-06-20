import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/review/data/models/review_model.dart';
import 'package:jecpoapp/widgets/multiple_media_grid/multiple_media_grid.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class ReviewCard extends StatelessWidget {
  final Reviews review;
  const ReviewCard({super.key,required this.review});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      height: 50.h,
                      width: 50.w,
                      decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.circular(10.r),
                        border: Border.all(
                            color: AppColors.blue0036C9,
                            width: 1.5),
                      ),
                      child: ClipRRect(
                          borderRadius:
                          BorderRadius.circular(10.r),
                          child: CustomImagePreview(review.user?.image ?? "")),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        mainAxisAlignment:
                        MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Text(
                                "${review.user?.firstName ?? ""} ${review.user?.lastName ?? ""}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium,
                              ),
                              SizedBox(
                                width: 20.w,
                              ),
                              Text(
                                review.createdAt ?? "",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                    color: AppColors
                                        .dark565656),
                              )
                            ],
                          ),
                          Row(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              IgnorePointer(
                                ignoring: true,
                                child: RatingBar.builder(
                                  initialRating: double.parse(review.rating!),
                                  minRating: 1,
                                  itemSize: 12.w,
                                  direction: Axis.horizontal,
                                  allowHalfRating: true,
                                  itemCount: 5,
                                  unratedColor:
                                  AppColors.grayEFEFF4,
                                  itemBuilder: (context, _) =>
                                      Icon(
                                        Icons.star_rounded,
                                        color: AppColors
                                            .yellowFFCC00,
                                      ),
                                  onRatingUpdate: (rating) {
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 5.w,
                              ),
                              Text(
                                review.rating.toString(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                    color: AppColors
                                        .dark323232),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text(
                  review.review ?? "",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(
                      color: AppColors.dark565656),
                )
              ],
            ),
          ),
          (review.images != null && review.images!.isNotEmpty) ? SizedBox(
              height: 50.h,
               width: 50.w,
              child: MultipleMediaGrid(imageUrls: review.images!)) : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
