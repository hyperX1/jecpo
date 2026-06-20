import 'package:google_fonts/google_fonts.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/home/data/models/categories_model.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class CategoryView extends StatefulWidget {
  const CategoryView({super.key, this.id, required this.categories});
  final int? id;
  final List<Categories> categories;

  @override
  State<CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<CategoryView> {
  final ValueNotifier<int> _currentIndexNotifier = ValueNotifier(0);
  final PageController _pageController = PageController(initialPage: 0);

  setIndex(int index) {
    _currentIndexNotifier.value = index;
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.id != null) {
        final initialIndex = widget.categories.indexWhere((category) => category.id == widget.id);
        if (initialIndex != -1) {
          setIndex(initialIndex);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Category List',
        actions: Container(
          height: 35.h,
          width: 35.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: Colors.black),
          ),
          child: Center(
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(
                  Icons.close,
                  size: 18,
                ),
              )),
        ),
      ),
      body: Row(
        children: [
          // Left Side: Category List
          ValueListenableBuilder<int>(
            valueListenable: _currentIndexNotifier,
            builder: (context, newIndex, _) {
              return SizedBox(
                width: 90.w,
                height: double.infinity,
                child: ListView.builder(
                  itemCount: widget.categories.length,
                  itemBuilder: (context, index) {
                    Categories category = widget.categories[index];
                    bool isSelected = index == newIndex;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => setIndex(index),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: 10.h, horizontal: 5.w),
                        color: isSelected
                            ? AppColors.primaryColor
                            : Colors.white,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomImagePreview(
                              category.icon ?? "",
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.primaryColor,
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            Text(
                              category.title ?? "",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0,
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.gray828282,
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
          // Right Side: Category Items Displayed in GridView
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.categories.length,
              scrollDirection: Axis.vertical,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, pageIndex) {
                List<CategoryItems>? categoryItems =
                    widget.categories[pageIndex].categoryItems;

                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.8,
                  ),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  itemCount: categoryItems?.length,
                  itemBuilder: (_, index) {
                    CategoryItems item = categoryItems![index];
                    return Column(
                      children: [
                        CustomImagePreview(
                          item.icon ?? "",
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        Text(
                          item.title ?? "",
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

