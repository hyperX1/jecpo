import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/payment_card_model.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class PaymentSelectionWidget extends StatefulWidget {
  final String totalPrice;
  final List<PaymentCardModel> model;
  final ValueChanged<PaymentCardModel> onSelectedCard;

  const PaymentSelectionWidget({
    super.key,
    required this.totalPrice,
    required this.model,
    required this.onSelectedCard,
  });

  @override
  State<PaymentSelectionWidget> createState() => _PaymentSelectionWidgetState();
}

class _PaymentSelectionWidgetState extends State<PaymentSelectionWidget> {
  late final List<PaymentCardModel> _cardsList;
  late final ValueNotifier<PaymentCardModel> _selectedModel;

  @override
  void initState() {
    super.initState();

    _cardsList = [
      PaymentCardModel(
        cardImage: Assets.svg.icMoney.path,
        cardNumber: null,
        cardType: "Cash",
      ),
      ...widget.model,
    ];

    _selectedModel = ValueNotifier(_cardsList.first);
  }

  @override
  void dispose() {
    _selectedModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
          border: Border(
            top: BorderSide(color: Colors.grey.withOpacity(0.08)),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.08),
              spreadRadius: 3,
              blurRadius: 10,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select Payment Method",
              style: Theme.of(context).textTheme.labelMedium,
            ),
            SizedBox(height: 10.h),
            ValueListenableBuilder<PaymentCardModel>(
              valueListenable: _selectedModel,
              builder: (context, selectedModel, child) {
                return CustomDropdown<PaymentCardModel>(
                  items: _cardsList,
                  selectedItem: selectedModel,
                  onChanged: (value) {
                    if (value != null) {
                      _selectedModel.value = value;
                    }
                  },
                  itemBuilder: (PaymentCardModel item) {
                    return Container(
                      decoration: BoxDecoration(color: Colors.white),
                      child: Row(
                        children: [
                          item.cardNumber != null
                              ? CustomImagePreview(item.cardImage ?? "")
                              : SvgPicture.asset(item.cardImage!),
                          SizedBox(width: 14.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item.cardNumber != null ? 'Debit/Credit Card' : 'Cash',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                if (item.cardNumber != null)
                                  Text(
                                    "**** **** **** ${item.cardNumber}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                      color: AppColors.dark565656,
                                      letterSpacing: 1,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: 'Total   ',
                        style: Theme.of(context).primaryTextTheme.displayMedium,
                        children: [
                          TextSpan(
                            text: '\$${widget.totalPrice}',
                            style:
                            Theme.of(context).primaryTextTheme.displayLarge,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "VAT included, where applicable",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        letterSpacing: 0,
                        color: AppColors.dark323232,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 20.w),
                Expanded(
                  child: AppButtonWidget(
                    label: 'Select Courier',
                    callback: () {
                      widget.onSelectedCard(_selectedModel.value);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

