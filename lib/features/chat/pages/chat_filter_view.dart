import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jecpoapp/configs/injector/injector_conf.dart';
import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/chat/bloc/filter_bloc/filter_bloc.dart';
import 'package:jecpoapp/features/chat/components/filter_option_tile.dart';
import 'package:jecpoapp/widgets/custom_appbar.dart';

class ChatFilterView extends StatefulWidget {
  const ChatFilterView({super.key});

  @override
  State<ChatFilterView> createState() => _ChatFilterViewState();
}

class _ChatFilterViewState extends State<ChatFilterView> {
  UserModel? _user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Filter for Chat",
      ),
      body: BlocProvider(
        create: (context) => getIt<FilterBloc>()..add(UserDetailsEvent()),
        child: BlocConsumer<FilterBloc, FilterState>(
          listener: (context, state) {
            if (state is UserDetailErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            } else if(state is SaveLoadingState){
              EasyLoading.show(status: 'Please wait...');
            }else if (state is SaveErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
              EasyLoading.dismiss();
            } else if (state is UserDetailSuccessState) {
              _user = state.userModel;
            } else if (state is SaveSuccessState) {
              EasyLoading.dismiss();
              _user = state.userModel;
            }
          },
          builder: (context, state) {
            final bloc = context.read<FilterBloc>();
            if (state is UserDetailLoadingState) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            return _user != null ? SafeArea(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 15.h,
                ),
                FilterOptionTile(
                  title: 'Exchange Email',
                  isEnabled: _user!.isExchangeEmail!,
                  onChanged: (value) {
                    _user?.isExchangeEmail = value;
                    bloc.add(SaveChangesEvent(userModel: _user!));
                  },
                ),
                FilterOptionTile(
                  title: 'Third-party links',
                  isEnabled: _user!.isLinks!,
                  onChanged: (value) {
                    _user?.isLinks = value;
                    bloc.add(SaveChangesEvent(userModel: _user!));
                  },
                ),
                FilterOptionTile(
                  title: 'Phone Numbers',
                  isEnabled: _user!.isPhoneNumber!,
                  onChanged: (value) {
                    _user?.isPhoneNumber = value;
                    bloc.add(SaveChangesEvent(userModel: _user!));
                  },
                ),
              ],
            )) :  const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
