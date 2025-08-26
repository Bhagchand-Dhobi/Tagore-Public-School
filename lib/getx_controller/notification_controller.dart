import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class NotificationController extends GetxController {
  final PageController pageController = PageController();


RxInt isSelected = 0.obs;
changeIndexColor(int index) {
  isSelected.value = index ;
}
}
