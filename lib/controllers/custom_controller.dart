import 'package:get/get.dart';

class CustomController extends GetxController {
  RxInt page = 20.obs;
  RxBool isLoadingMore = false.obs;
}
