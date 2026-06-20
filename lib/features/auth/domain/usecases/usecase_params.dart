import 'change_password_usecase.dart' as forgot_password_params;
import 'login_usecase.dart' as login_params;
import 'verify_otp_usecase.dart' as otp_params;
import 'reset_password_usecase.dart' as reset_password_params;
import 'register_usecase.dart' as register_params;
import 'auth_social_login_use_case.dart' as social_login_params;

typedef RegisterParams = register_params.Params;
typedef LoginParams = login_params.Params;
typedef OtpParams = otp_params.Params;
typedef ForgotPasswordParams = forgot_password_params.Params;
typedef ResetPasswordParams = reset_password_params.Params;
typedef SocialLoginParams = social_login_params.Params;
