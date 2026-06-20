import 'dart:ui';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/cart/data/models/my_cart_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/dispute/data/models/media_file_model.dart';
import 'package:jecpoapp/features/review/data/models/write_review_model.dart';
import 'package:jecpoapp/features/review/domain/bloc/add_review_bloc/add_review_bloc.dart';

class WriteReviewView extends StatefulWidget {
  final Cart orderEntity;
  final String orderStatus;
  const WriteReviewView(
      {super.key, required this.orderEntity, required this.orderStatus});

  @override
  State<WriteReviewView> createState() => _WriteReviewViewState();
}

class _WriteReviewViewState extends State<WriteReviewView> {
  final _reviewController = TextEditingController();

  final ValueNotifier<List<MediaFile>> _mediaNotifier = ValueNotifier([]);

  num _ratingValue = 1;

  @override
  void dispose() {
    _reviewController.dispose();
    _mediaNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Write a review',
        bottom: false,
      ),
      body: BlocProvider(
        create: (context) => getIt<AddReviewBloc>(),
        child: BlocConsumer<AddReviewBloc, AddReviewState>(
          listener: (context, state) {
            if (state is WriteErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            } else if (state is WriteSuccessState) {
              Navigator.pushReplacementNamed(
                  context, Routes.reviewView,arguments: {
                    'product_id' : state.productId
              });
            }
          },
          builder: (context, state) {
            final bloc = context.read<AddReviewBloc>();
            return SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Column(
                  children: [
                    OrderWidget(
                      entity: widget.orderEntity,
                      orderStatus: widget.orderStatus,
                      isDispute: false,
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    Text(
                      "How is your experience?",
                      style: Theme.of(context).primaryTextTheme.headlineLarge,
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    Text(
                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .primaryTextTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.dark323232),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    RatingBar.builder(
                      initialRating: 1,
                      minRating: 1,
                      itemSize: 60.w,
                      direction: Axis.horizontal,
                      allowHalfRating: true,
                      itemCount: 5,
                      itemBuilder: (context, _) => Icon(
                        Icons.star_rounded,
                        color: AppColors.yellowFFCC00,
                      ),
                      onRatingUpdate: (rating) {
                        _ratingValue = rating;
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    CustomTextField(
                      controller: _reviewController,
                      hintText: 'Write a review here...',
                      hintStyle: Theme.of(context)
                          .primaryTextTheme
                          .headlineSmall
                          ?.copyWith(color: AppColors.gray5D5D5D),
                      maxLines: 4,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Add Image and Video",
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .primaryTextTheme
                            .bodySmall
                            ?.copyWith(color: AppColors.dark323232),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () async {
                        if (_mediaNotifier.value.length >= 5) {
                          AppSnackBar.showErrorMessage(
                              'You can only upload up to 5 media files.');
                          return;
                        }
                        final result = await Util.pickMedia();
                        if (result != null) {
                          if (Util.checkVideoExtension(result.extension!)) {
                            final thumbnailPath = await Util.getVideoThumbnail(result.path!);
                            _mediaNotifier.value = [
                              ..._mediaNotifier.value,
                              MediaFile(
                                file: File(thumbnailPath!),
                                originalFile: File(result.path!),
                                isVideo: true,
                              ),
                            ];
                          } else {
                            _mediaNotifier.value = [
                              ..._mediaNotifier.value,
                              MediaFile(
                                file: File(result.path!),
                                originalFile: File(result.path!),
                                isVideo: false,
                              ),
                            ];
                          }
                        }
                      },
                      child: DottedBorder(
                        color: AppColors.primaryColor,
                        borderType: BorderType.RRect,
                        dashPattern: [8, 4],
                        radius: Radius.circular(18.r),
                        padding: EdgeInsets.zero,
                        strokeWidth: 1,
                        child: Container(
                          width: double.maxFinite,
                          padding: EdgeInsets.symmetric(vertical: 20.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.r),
                            color: AppColors.purpleDFD7DE,
                          ),
                          child: Column(
                            children: [
                              SvgPicture.asset(Assets.svg.icGallery.path),
                              SizedBox(
                                height: 5.h,
                              ),
                              Text(
                                "Upload image or video",
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .bodySmall
                                    ?.copyWith(color: AppColors.dark323232),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    ValueListenableBuilder<List<MediaFile>>(
                      valueListenable: _mediaNotifier,
                      builder: (context, mediaList, child) {
                        return Padding(
                          padding: EdgeInsets.only(top: 20.h),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Wrap(
                              spacing: 15,
                              children: mediaList.map((media) {
                                return Stack(
                                  clipBehavior: Clip.none,
                                  alignment: Alignment.center,
                                  children: [
                                    Container(
                                      width: 55.w,
                                      height: 55.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12.r),
                                        border: Border.all(
                                            color: AppColors.primaryColor),
                                        image: DecorationImage(
                                          image: FileImage(media
                                              .file),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    if (media.isVideo)
                                      ClipRect(
                                        child: BackdropFilter(
                                          filter: ImageFilter.blur(
                                              sigmaX: 10.0, sigmaY: 10.0),
                                          child: Container(
                                            width: 20.0,
                                            height: 20.0,
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade300
                                                  .withOpacity(0.5),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.play_arrow,
                                              size: 14.w,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    Positioned(
                                      top: -5,
                                      right: -10,
                                      child: GestureDetector(
                                        behavior: HitTestBehavior.opaque,
                                        onTap: () {
                                          _mediaNotifier.value = _mediaNotifier
                                              .value
                                              .where((mediaFile) =>
                                                  mediaFile != media)
                                              .toList();
                                        },
                                        child: CircleAvatar(
                                          backgroundColor: AppColors.purpleDFD7DE,
                                          radius: 12.r,
                                          child: Icon(
                                            Icons.close,
                                            color: AppColors.primaryColor,
                                            size: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    AppButtonWidget(
                      label: 'Submit Review',
                      isLoading: state is WriteLoadingState,
                      callback: () {
                        final List<File> mediaFiles = _mediaNotifier.value
                            .map((media) => media.originalFile)
                            .toList();
                        bloc.add(
                          WriteReviewEvent(
                            model: WriteReviewModel(
                              productId: widget.orderEntity.productId.toString(),
                              review: _reviewController.text,
                              rating: _ratingValue,
                              images: mediaFiles,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
