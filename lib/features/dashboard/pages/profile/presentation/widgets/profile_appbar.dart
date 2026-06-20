import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class ProfileAppbar extends StatelessWidget {
  final UserModel? user;
  const ProfileAppbar({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(left: 14.w, right: 14.w, bottom: 14.h),
        child: Row(
          children: [
            CustomImagePreview(
              user?.image ?? "",
              size: 70.r,
              isCircular: true,
            ),
            SizedBox(
              width: 10.w,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${user?.firstName ?? ""} ${user?.lastName ?? ""}",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(color: Colors.white, height: 1),
                  ),
                  Text(
                    user?.email ?? "",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(
                        color: AppColors.grayB5B5B5, height: 1),
                  )
                ],
              ),
            ),
            SizedBox(
              width: 10.w,
            ),
            InkWell(
              onTap: () =>
                  Navigator.pushNamed(context, Routes.favouriteView),
              child: Column(
                children: [
                  SvgPicture.asset(
                    Assets.svg.icHeart.path,
                    height: 20.h,
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Text(
                    "Favourite",
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(color: Colors.white),
                  )
                ],
              ),
            )
          ],
        )
    );
  }
}
