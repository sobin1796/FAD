import 'package:FAD/features/forgot_password/presentation/controllers/forgot_password_bindings.dart';
import 'package:FAD/features/forgot_password/presentation/screens/forgot_password_screen.dart';
import 'package:FAD/features/home/presentation/controllers/home_bindings.dart';
import 'package:FAD/features/home/presentation/screens/home_screen.dart';
import 'package:FAD/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:FAD/features/otp_verify/presentation/controllers/otp_verify_bindings.dart';
import 'package:FAD/features/otp_verify/presentation/screens/otp_verify_screen.dart';
import 'package:FAD/features/password_change/presentation/controllers/password_change_bindings.dart';
import 'package:FAD/features/password_change/presentation/screens/password_change_screen.dart';
import 'package:FAD/features/refer/presentation/screens/refer_screen.dart';
import 'package:FAD/features/sign_in/presentation/controllers/sign_in_bindings.dart';
import 'package:FAD/features/sign_in/presentation/screens/sign_in_screen.dart';
import 'package:FAD/features/sign_up/presentation/controllers/sign_up_bindings.dart';
import 'package:FAD/features/sign_up/presentation/screens/sign_up_screen.dart';
import 'package:FAD/features/splash/splash_screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const String splash = '/';
  static const String loginPage = '/login';
  static const String main = '/main';
  static const String onboarding = '/onboarding';
  static const String signIn = '/signIn';
  static const String forgotPasswordScreen = '/forgotPasswordScreen';
  static const String otp = '/otp';
  static const String success = '/success';
  static const String passwordChangeScreen = '/passwordChangeScreen';
  static const String akunaClass = '/akunaClass';
  static const String changePassword = '/changePassword';
  static const String signUp = '/signUp';
  static const String homeScreen = '/homeScreen';
  static const String subjectContent = '/subjectContent';
  static const String walletScreen = '/walletScreen';
  static const String otpVerifyScreen = '/otpVerifyScreen';
  static const String referScreen = '/referScreen';

  static const String chatConversationScreen = '/chatConvesationScreen';
  static List<GetPage<dynamic>>? appPages = [
    GetPage(
      name: homeScreen,
      page: () => const HomeScreen(),
      binding: HomeBindings(),
    ),
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: onboarding,
      page: () => const OnboardingScreen(),
    ),
    GetPage(
      name: forgotPasswordScreen,
      page: () => const ForgotPasswordScreen(),
      binding: ForgotPasswordBindings(),
    ),
    GetPage(
      name: signUp,
      page: () => const SignUpScreen(),
      binding: SignUpBindings(),
    ),
    GetPage(
      name: signIn,
      page: () => const SignInScreen(),
      binding: SignInBindings(),
    ),
    GetPage(
      name: otpVerifyScreen,
      page: () => const OtpVerifyScreen(),
      binding: OtpVerifyBindings(),
    ),
    GetPage(
      name: passwordChangeScreen,
      page: () => const PasswordChangeScreen(),
      binding: PasswordChangeBindings(),
    ),
    GetPage(
      name: referScreen,
      page: () => const ReferScreen(),
    ),
  ];
}
