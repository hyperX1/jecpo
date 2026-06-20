import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:jecpoapp/core/utils/input_formatters/card_month_formatter.dart';
import 'package:jecpoapp/core/utils/input_formatters/card_number_formatter.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/manage_card/domain/bloc/card_bloc.dart';

class AddCardPaymentSheet extends StatelessWidget {
  AddCardPaymentSheet({super.key});
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
  value:  getIt<CardBloc>(),
  child: BlocConsumer<CardBloc, CardState>(
    listener: (context, state) {
      if (state is AddCardErrorState) {
        AppSnackBar.showToast(state.failure?.message ?? 'Error',isError: true,gravity: ToastGravity.TOP);
      }else if (state is AddCardSuccessState){
        Navigator.pop(context,true);
      }
    },
    builder: (context, state) {
      final bloc = context.read<CardBloc>();
      return SafeArea(
        child: Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            width: double.maxFinite,
            padding:
                EdgeInsets.only(left: 18.w, right: 18.w, bottom: 6.h, top: 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Add Card Details",
                  style: Theme.of(context).primaryTextTheme.displayLarge,
                ),
                SizedBox(
                  height: 3.h,
                ),
                Text(
                  "Please enter the card details",
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                SizedBox(
                  height: 20.h,
                ),
                CustomTextField(
                    controller: _nameController,
                    hintText: 'Name on Card'),
                SizedBox(
                  height: 10.h,
                ),
                CustomTextField(
                  controller: _numberController,
                  hintText: 'Card Number',
                  textInputType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(16),
                    CardNumberInputFormatter()
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _expiryController,
                        hintText: 'Expiry',
                        textInputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(4),
                          CardMonthInputFormatter()
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 15.w,
                    ),
                    Expanded(
                      child: CustomTextField(
                        controller: _cvvController,
                        hintText: 'CVV',
                        textInputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(3),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 30.h,
                ),
                AppButtonWidget(
                    label: 'Add Card',
                    isLoading: state is AddCardLoadingState,
                    callback: (){
                      bloc.add(AddCardEvent(
                          name: _nameController.text,
                          number: _numberController.text,
                          expiry: _expiryController.text,
                          cvv: _cvvController.text));
                    }),
                SizedBox(
                  height: 5.h,
                ),
                TextButtonWidget(
                    onPressed: () => state is AddCardLoadingState ? null : Navigator.pop(context), text: "Cancel")
              ],
            ),
          ),
        ),
      );
    },
    ),
);
  }
}
