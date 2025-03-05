import 'package:bps_mobile/screens/kyc/choose_document/choose_document_screen.dart';
import 'package:get/get.dart';

class VerifyIdentityController extends GetxController {

  bool loader = false;

  void chooseDocBtn(){
    Get.to(() => const ChooseDocumentScreen());
  }
}