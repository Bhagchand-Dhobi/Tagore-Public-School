import 'package:get/get.dart';

class DashboardController extends GetxController{

  var changeIndex = (0).obs;

  void selectStudent(int index) {
    changeIndex.value = index;
  }
}
