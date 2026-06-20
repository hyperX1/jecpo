import 'package:jecpoapp/exports.dart';
import 'package:jecpoapp/features/auth/data/models/user_model.dart';
import 'package:jecpoapp/features/dashboard/pages/profile/presentation/pages/edit_profile/domain/bloc/edit_profile_bloc.dart';
import 'package:jecpoapp/widgets/custom_image_preview.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  UserModel? _user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Edit Profile',
      ),
      body: BlocProvider(
        create: (context) => getIt<EditProfileBloc>()..add(UserDetailsEvent()),
        child: BlocConsumer<EditProfileBloc, EditProfileState>(
          listener: (context, state) {
            if (state is UserDetailErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            } else if (state is SaveErrorState) {
              AppSnackBar.showErrorMessage(state.failure?.message ?? 'Error');
            } else if (state is UserDetailSuccessState) {
              _user = state.userModel;
            } else if (state is SaveSuccessState) {
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            final bloc = context.read<EditProfileBloc>();
            if (state is UserDetailLoadingState) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            return SafeArea(
              child: CustomScrollView(
                slivers: [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 20.h),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              CustomImagePreview(
                                _user?.image ?? "",
                                fit: BoxFit.cover,
                                isCircular: true,
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                              backgroundColor:
                                                  AppColors.primaryColor,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(18.r),
                                              ),
                                              title: Column(
                                                children: [
                                                  AppButtonWidget(
                                                      label: 'Open Camera',
                                                      color: Colors.white,
                                                      textColor: AppColors
                                                          .primaryColor,
                                                      callback: () async {
                                                        Navigator.pop(context);
                                                        String? image = await Util
                                                            .openCameraOrGallery(
                                                                pickerType:
                                                                    'camera');
                                                        setState(() {
                                                          _user?.image = image;
                                                        });
                                                      }),
                                                  SizedBox(
                                                    height: 20.h,
                                                  ),
                                                  AppButtonWidget(
                                                      label:
                                                          'Upload from Gallery',
                                                      color: Colors.white,
                                                      textColor: AppColors
                                                          .primaryColor,
                                                      callback: () async {
                                                        Navigator.pop(context);
                                                        String? image = await Util
                                                            .openCameraOrGallery(
                                                                pickerType:
                                                                    'gallery');
                                                        setState(() {
                                                          _user?.image = image;
                                                        });
                                                      }),
                                                ],
                                              ),
                                            ),
                                    );
                                  },
                                  child: CircleAvatar(
                                    radius: 17.r,
                                    backgroundColor: AppColors.primaryColor,
                                    child: SvgPicture.asset(
                                      Assets.svg.icCamera.path,
                                      height: 15.h,
                                      width: 15.w,
                                      colorFilter: const ColorFilter.mode(
                                          Colors.white, BlendMode.srcIn),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Text(
                            "${_user?.firstName} ${_user?.lastName}",
                            style: Theme.of(context)
                                .primaryTextTheme
                                .headlineLarge,
                          ),
                          SizedBox(
                            height: 30.h,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  controller: TextEditingController(
                                      text: _user?.firstName),
                                  hintText: 'First name',
                                  onChanged: (value) {
                                    _user?.firstName = value;
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 10.w,
                              ),
                              Expanded(
                                child: CustomTextField(
                                  controller: TextEditingController(
                                      text: _user?.lastName),
                                  hintText: 'Last name',
                                  onChanged: (value) {
                                    _user?.lastName = value;
                                  },
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          CustomTextField(
                            controller:
                                TextEditingController(text: _user?.email),
                            hintText: 'Email Address',
                            textInputType: TextInputType.emailAddress,
                            enabled: false,
                          ),
                          const Spacer(),
                          AppButtonWidget(
                              label: 'Save Changes',
                              isLoading: state is SaveLoadingState,
                              callback: () =>
                                  bloc.add(SaveChangesEvent(userModel: _user!),),),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
