import 'package:csc_picker/csc_picker.dart';
import 'package:flutter_phone_number_field/flutter_phone_number_field.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/checkout/data/models/address_model.dart';
import 'package:jecpoapp/features/checkout/domain/bloc/address_bloc/address_bloc.dart';
import 'package:jecpoapp/widgets/custom_checkbox.dart';

class AddDeliveryAddressView extends StatefulWidget {
  final AddressModel? isEditModel;
  const AddDeliveryAddressView({super.key, this.isEditModel});

  @override
  State<AddDeliveryAddressView> createState() => _AddDeliveryAddressViewState();
}

class _AddDeliveryAddressViewState extends State<AddDeliveryAddressView> {
  final ValueNotifier<bool> _isHomeSelected = ValueNotifier(true);
  final ValueNotifier<bool> _isTermsAgreed = ValueNotifier(true);

  final _nameController = TextEditingController();
  final _areaCodeController = TextEditingController();
  final _completeAddressController = TextEditingController();
  final _phoneController = TextEditingController();
  String _country = "";
  String _region = "";
  String _city = "";
  String? _initialPhoneCode;
  String? _phoneNumber;

  @override
  void initState() {
    super.initState();
    if (widget.isEditModel != null) {
      final editModel = widget.isEditModel!;

      _nameController.text = editModel.fullname ?? '';
      String phoneNumber = editModel.phone!;
      _phoneController.text = PhoneNumber.getNumber(phoneNumber);
      Country number = PhoneNumber.getCountry(phoneNumber);
      _phoneNumber = number.dialCode;
      _initialPhoneCode = number.code;
      _country = editModel.country ?? '';
      _region = editModel.region ?? '';
      _city = editModel.city ?? '';
      _areaCodeController.text = editModel.postcode ?? '';
      _completeAddressController.text = editModel.address ?? '';
      _isHomeSelected.value = editModel.label == 'home'.firstWord;
      _isTermsAgreed.value = editModel.isDefault ?? false;
    }
  }

  @override
  void dispose() {
    _isHomeSelected.dispose();
    _isTermsAgreed.dispose();
    _nameController.dispose();
    _areaCodeController.dispose();
    _completeAddressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grayF3F3F3,
      appBar: CustomAppBar(
        backgroundColor: AppColors.grayF3F3F3,
        title: widget.isEditModel != null ? 'Edit Delivery Address' : 'Add Delivery Address',
        bottom: false,
      ),
      body: BlocProvider(
        create: (context) => getIt<AddressBloc>(),
        child: BlocConsumer<AddressBloc, AddressState>(
          listener: (context, state) {
            if (state is AddAddressErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            } else if (state is AddAddressSuccessState) {
              AppSnackBar.showMessage(state.message);
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: CustomScrollView(
                  slivers: [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomTextField(
                            controller: _nameController,
                            hintText: 'Full Name',
                            fillColor: AppColors.grayFCFCFC,
                          ),
                          SizedBox(height: 10.h),
                          IntlPhoneTextField(
                            fillColor: AppColors.grayFCFCFC,
                            controller: _phoneController,
                            hintText: 'Phone Number',
                            onCountryChanged: (value) {
                              _phoneNumber = value.dialCode;
                            },
                            initialValue: _initialPhoneCode,
                          ),
                          SizedBox(height: 10.h),
                          CSCPicker(
                            showStates: true,
                            showCities: true,
                            layout: Layout.vertical,
                            dropdownDecoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18.0).r,
                              color: AppColors.grayFCFCFC,
                            ),
                            disabledDropdownDecoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18.0).r,
                              color: AppColors.grayFCFCFC,
                            ),
                            selectedItemStyle: Theme.of(context)
                                .inputDecorationTheme
                                .hintStyle,
                            dropdownHeadingStyle:
                            Theme.of(context).textTheme.bodyLarge,
                            dropdownItemStyle:
                            Theme.of(context).textTheme.bodyMedium,
                            flagState: CountryFlag.SHOW_IN_DROP_DOWN_ONLY,
                            currentCountry: _country.isNotEmpty ? _country : null,
                            currentState: _region.isNotEmpty ? _region : null,
                            currentCity: _city.isNotEmpty ? _city : null,
                            stateDropdownLabel: 'Province/Region',
                            stateSearchPlaceholder: 'Search Province/Region',
                            dropdownDialogRadius: 15.0,
                            searchBarRadius: 15.0,
                            onCountryChanged: (value) {
                              _country = value;
                            },
                            onStateChanged: (value) {
                              _region = value ?? "";
                            },
                            onCityChanged: (value) {
                              _city = value ?? "";
                            },
                          ),
                          SizedBox(height: 10.h),
                          CustomTextField(
                            controller: _areaCodeController,
                            hintText: 'Area Code',
                            fillColor: AppColors.grayFCFCFC,
                          ),
                          SizedBox(height: 10.h),
                          CustomTextField(
                            controller: _completeAddressController,
                            hintText: 'Complete Address',
                            fillColor: AppColors.grayFCFCFC,
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            "Select a label for effective delivery",
                            style: GoogleFonts.poppins(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.dark323232,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            children: [
                              ValueListenableBuilder<bool>(
                                valueListenable: _isHomeSelected,
                                builder: (context, isHomeSelected, child) {
                                  return GestureDetector(
                                    onTap: () {
                                      _isHomeSelected.value = true;
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                                      decoration: BoxDecoration(
                                        color: isHomeSelected
                                            ? AppColors.primaryColor
                                            : Colors.transparent,
                                        border: Border.all(
                                            color: isHomeSelected
                                                ? Colors.transparent
                                                : AppColors.primaryColor),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        'Home',
                                        style: TextStyle(
                                            color: isHomeSelected
                                                ? Colors.white
                                                : AppColors.primaryColor),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              SizedBox(width: 10.w),
                              ValueListenableBuilder<bool>(
                                valueListenable: _isHomeSelected,
                                builder: (context, isHomeSelected, child) {
                                  return GestureDetector(
                                    onTap: () {
                                      _isHomeSelected.value = false;
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                                      decoration: BoxDecoration(
                                        color: isHomeSelected
                                            ? Colors.transparent
                                            : AppColors.primaryColor,
                                        border: Border.all(
                                            color: isHomeSelected
                                                ? AppColors.primaryColor
                                                : Colors.transparent),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        'Office',
                                        style: GoogleFonts.poppins(
                                            color: isHomeSelected
                                                ? AppColors.primaryColor
                                                : Colors.white),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 30.h),
                          Row(
                            children: [
                              ValueListenableBuilder<bool>(
                                valueListenable: _isTermsAgreed,
                                builder: (context, selection, _) {
                                  return CustomCheckbox(
                                    selected: selection,
                                    onChanged: (value) {
                                      _isTermsAgreed.value = value;
                                    },
                                  );
                                },
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: Text(
                                  'Make default delivery Address',
                                  style: Theme.of(context).primaryTextTheme.displaySmall,
                                  overflow: TextOverflow.fade,
                                  maxLines: 2,
                                ),
                              )
                            ],
                          ),
                          Spacer(),
                          SizedBox(height: 10.h),
                          AppButtonWidget(
                            label: widget.isEditModel != null ? 'Update' : 'Save',
                            isLoading: state is AddAddressLoadingState,
                            callback: () => _addAddress(context),
                          ),
                        ],
                      ),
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

  void _addAddress(BuildContext context) {
    final bloc = context.read<AddressBloc>();
    final model = AddressModel(
      fullname: _nameController.text,
      phone: "+$_phoneNumber${_phoneController.text}",
      country: _country,
      region: _region,
      city: _city,
      postcode: _areaCodeController.text,
      address: _completeAddressController.text,
      label: _isHomeSelected.value ? 'home' : 'office',
      isDefault: _isTermsAgreed.value,
      shippingAddressId: widget.isEditModel?.id,
    );
    if(widget.isEditModel != null){
      bloc.add(UpdateAddressEvent(model: model));
    }else{
      bloc.add(AddAddressEvent(model: model));
    }
  }
}
