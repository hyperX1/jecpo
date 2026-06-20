import 'package:jecpoapp/exports.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? actions;
  final bool showBackButton;
  final Widget? customLeadingWidget;
  final Widget? customBottom;
  final bool bottom;
  final double? height;
  final Color? backgroundColor;
  final bool centerTitle;
  final Widget? customTitle;
  final double? leadingWidth;

  const CustomAppBar(
      {super.key,
      this.title,
      this.actions,
      this.customBottom,
      this.showBackButton = true,
      this.customLeadingWidget,
      this.bottom = true,
      this.height,
      this.backgroundColor,
      this.centerTitle = true,
      this.customTitle, this.leadingWidth});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? AppColors.grayFCFCFC,
      scrolledUnderElevation: 0,
      elevation: 0,
      leadingWidth: leadingWidth ?? 50.w,
      centerTitle: centerTitle,
      leading: Visibility(
        visible: showBackButton,
        child: customLeadingWidget ??
            InkWell(
              onTap: () => Navigator.pop(context),
              child: Center(
                child: Container(
                  height: 26.h,
                  width: 26.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(color: Colors.black),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      Assets.svg.icBackArrow.path,
                      height: 10.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
      ),
      title: customTitle ??
          (title != null
              ? Text(
                  title!,
                  style: Theme.of(context).primaryTextTheme.labelSmall,
                )
              : const SizedBox.shrink()),
      actions: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Center(child: actions),
        )
      ],
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Visibility(
          visible: bottom,
          child: customBottom ??
              Padding(
                padding: EdgeInsets.only(top: 10),
                child: Divider(height: 1),
              ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? kToolbarHeight);
}
