import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tagore_public_school/app_colors/app_colors.dart';
import 'package:tagore_public_school/getx_controller/dashboard_controller.dart';
import '../../getx_controller/getx_controller.dart';
import '../account/account_screen.dart';
import '../home_screen/home_screen.dart';
import '../notification_screen/notification_screen.dart';
import '../track_child/track_child_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  final StudentController controller = Get.put(StudentController());
  final DashboardController controller1 = Get.put(DashboardController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Obx(()=>BottomNavigationBar(
        currentIndex: controller1.changeIndex.value,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textcolorblack,
        backgroundColor: AppColors.background,
        onTap: (value){
          controller1.selectStudent(value);
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Notification",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_pin),
            label: "Track Child",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "My Account",
          ),
        ],
      ),) ,

      body: Obx(()=>switch(controller1.changeIndex.value){
        0 => HomeScreen(),
        1 => NotificationScreen(),
        2 => TrackChildScreen(),
        3 => AccountScreen(),
        int() => throw UnimplementedError(),
      }
      ) ,
    );
  }
}
