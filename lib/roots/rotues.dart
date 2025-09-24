import 'package:get/get.dart';
import 'package:pureluxhire_ecommerce_app/fetures/authentication/forgetpassword/newpassword.dart';

import '../fetures/authentication/forgetpassword/forget_password_code.dart';
import '../fetures/authentication/screen/sign_up_verificatiion.dart';
import '../fetures/home_flow/presentation/screen/roling_screen.dart';
import '../fetures/splash/presentation/screen/splesh_scrren.dart';

class Rotues {
  static const String splashScreen = '/splashScreen';
  static const String roloing = '/rolingScreen';
  static const String signUpVerification = '/signUpVerification';
  static const String forgetPasswordCode = '/forgetPasswordCode';
  static const String newPassword = '/newpassword';
  static List<GetPage> routes = [
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: roloing, page: () => RolingScreen()),
    GetPage(name: signUpVerification, page: () => SignUpVerification()),
    GetPage(name: forgetPasswordCode, page: () => ForgetPasswordCode()),
    GetPage(name: newPassword, page: () => NewPasswerd()),
  ];
}
