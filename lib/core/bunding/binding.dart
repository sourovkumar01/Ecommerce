
import 'package:get/get.dart';
import 'package:pureluxhire_ecommerce_app/fetures/authentication/controllers/sign_up_controller.dart';



class AppBinding extends Bindings {
  @override
  void dependencies() {
     Get.lazyPut<SignUpController>(()=>SignUpController());
     
   
  }
}
