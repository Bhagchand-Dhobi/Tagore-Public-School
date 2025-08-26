import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tagore_public_school/app_colors/app_colors.dart';
import '../../getx_controller/getx_controller.dart';
import '../child_details_form/child_details_form.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StudentController controller = Get.put(StudentController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Icon(Icons.notifications),
          ),
        ],
        title: Text(
          "Home",
          style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w400),
        ),
        foregroundColor: Colors.black,
        elevation: 0, // remove default shadow
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.withOpacity(.4), height: 1),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Welcome Rajeev!",
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(height: 80),
              Obx(
                    () => studentCard(
                  0,
                  "Sunny Sharma",
                  "VIIth - C",
                  imageUrl: "assets/images/home_screen_boy.png",
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                    () => studentCard(
                  1,
                  "Divyanshi",
                  "Vth - C",
                  imageUrl: "assets/images/home_screen.png",
                ),
              ),
              SizedBox(height: 150),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    final index = controller.selectedIndex.value;
                    if (index == -1) {
                      Get.snackbar("Alert", "Please select a student");
                    } else {
                      String name = index == 0 ? "Sunny Sharma" : "Divyanshi";
                      Get.snackbar("Selected", "You selected: $name");
                      Get.to(ChildDetailsForm());
                    }
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: Text(
                    "Continue",
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget studentCard(
      int index,
      String name,
      String standard, {
        String? imageUrl,
      }) {
    return GestureDetector(
      onTap: () => controller.selectStudent(index),
      child: Container(
        padding: const EdgeInsets.all(12),
        width: double.infinity,
        height: 173,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: controller.selectedIndex.value == index
                ? Colors.blue
                : Colors.grey.shade300,
            width: controller.selectedIndex.value == index ? 2.5 : 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            if (imageUrl != null)
              ClipOval(
                child: Image.asset(
                  // ✅ fixed: asset image
                  imageUrl,
                  width: 157,
                  height: 157,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  standard,
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
