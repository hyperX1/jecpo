import 'package:google_fonts/google_fonts.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/address_model.dart';

class AddressTile extends StatelessWidget {
  final AddressModel address;
  final VoidCallback onTapEdit;
  final VoidCallback? onTap;
  final bool isSelected;
  const AddressTile({super.key, required this.address, required this.onTapEdit, this.onTap, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.fromLTRB(20.w, 10.h, 10.w, 15.h),
        decoration: BoxDecoration(
            color: AppColors.grayF5F5F5,
            border: Border.all(
              color: isSelected ? AppColors.primaryColor : Colors.transparent,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(18.r)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                    child: Text(
                  address.fullname ?? "",
                  style: Theme.of(context).primaryTextTheme.titleMedium,
                ),
                ),
                SizedBox(
                  width: 5.w,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
                  decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(8.r)),
                  child: Center(
                    child: Text(
                      address.label?.capitalizeFirstWord ?? "",
                      style: GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w600, letterSpacing: 0,color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(
                  width: 10.w,
                ),
                Spacer(),
                InkWell(
                  onTap: onTapEdit,
                  child: Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(9.r),
                    ),
                    child: SvgPicture.asset(Assets.svg.icEdit.path),
                  ),
                )
              ],
            ),
            Text(
              address.phone ?? "",
              style: Theme.of(context)
                  .primaryTextTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.dark323232),
            ),
            SizedBox(
              height: 3.h,
            ),
            Text(
              '${address.city ?? ""}, ${address.country ?? ""}',
              style: Theme.of(context)
                  .primaryTextTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.dark323232),
            ),
            SizedBox(
              height: 3.h,
            ),
            Text(
              address.postcode ?? "",
              style: Theme.of(context)
                  .primaryTextTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.dark323232),
            ),
            SizedBox(
              height: 3.h,
            ),
            Text(
              address.address ?? "",
              style: Theme.of(context)
                  .primaryTextTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.dark323232),
            ),
          ],
        ),
      ),
    );
  }
}
