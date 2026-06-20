import 'package:jecpoapp/exports.dart';

class AuthScaffold extends StatelessWidget {
  final Widget child;

  const AuthScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        children: [
          SafeArea(
            child: Container(
              width: 0.23.sw,
              height: 0.12.sh,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Assets.images.jecpoLogo.path),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          SizedBox(height: 0.02.sh),
          Expanded(
            child: Container(
              width: 1.sw,
              decoration: BoxDecoration(
                color: AppColors.whiteFFFFFF,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(23.r),
                  topRight: Radius.circular(23.r),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.06.sw, vertical: 0.03.sh),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
