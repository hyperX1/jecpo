import 'package:jecpoapp/exports.dart';

class MyOrderCard extends StatelessWidget {
  final int pendingOrders;
  final int deliveredOrders;
  const MyOrderCard({super.key, required this.pendingOrders, required this.deliveredOrders});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      width: double.maxFinite,
      decoration: BoxDecoration(
          color: AppColors.whiteFAFAFA,
          borderRadius: BorderRadius.circular(12.r)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "My Orders",
            style: Theme.of(context).primaryTextTheme.titleMedium,
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Text(
                      pendingOrders.toString(),
                      style: Theme.of(context)
                          .primaryTextTheme
                          .displayLarge,
                    ),
                    Text(
                      "Pending\nOrders",
                      style: Theme.of(context)
                          .primaryTextTheme
                          .bodySmall,
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      deliveredOrders.toString(),
                      style: Theme.of(context)
                          .primaryTextTheme
                          .displayLarge,
                    ),
                    Text(
                      "Completed\nOrders",
                      style: Theme.of(context)
                          .primaryTextTheme
                          .bodySmall,
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
