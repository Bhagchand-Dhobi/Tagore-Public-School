import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tagore_public_school/app_colors/app_colors.dart';
import '../../getx_controller/onboarding_controller.dart';
import '../dashboard_screen/dashboard_screen.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.background,
      appBar: controller.currentPage.value == 2
          ? AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,

        elevation: 0,
        centerTitle: true,
        title: Text(
          "Verify Your Number",
          style: GoogleFonts.inter(
              fontSize: 15, fontWeight: FontWeight.w400),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child:
          Container(color: Colors.grey.withOpacity(.4), height: 1),
        ),
      )
          : null,

      body: GestureDetector(
        onTap: (){
          FocusScope.of(context).unfocus();

        },
        child: Stack(
          children: [
            PageView(
              controller: controller.pageController,
              onPageChanged: controller.updatePage,
              children: [
                // Page 1
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                  child: Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * .5,
                        child: Image.asset("assets/images/onboardin_payment.png"),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Make Payment",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 29,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textcolorblack,
                        ),
                      ),
                      SizedBox(height: 5),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          "Reference site about Lorem Ipsum, givingin information on its origins, as well as",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textcolorblack,
                          ),
                        ),
                      ),
                      SizedBox(height: 50),
                    ],
                  ),
                ),
                // Page 2
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  child: Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * .5,
                        child: Image.asset("assets/images/onboarding_subscribe.png"),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Get Notification",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 29,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textcolorblack,
                        ),
                      ),
                      SizedBox(height: 5),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          "Reference site about Lorem Ipsum, giving information on its origins, as well as",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textcolorblack,
                          ),
                        ),
                      ),
                      SizedBox(height: 50),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  child: Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * .5,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 5),
                          child: Image.asset("assets/images/verify.png"),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Enter the 4-digit code",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textcolorblack,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "sent to +91- 8527866764",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textcolorblack,
                        ),
                      ),
                      SizedBox(height: 20),
                      OtpTextField(
                        numberOfFields: 4,
                        borderColor: AppColors.darkGrey,
                        focusedBorderColor: AppColors.darkGrey,
                        showFieldAsBox: false,
                        borderWidth: 4.0,
                        onCodeChanged: (String code) {},
                        onSubmit: (String verificationCode) {},
                      ),
                    ],
                  ),
                )
              ],
            ),

            // Positioned Bottom Section
            Positioned(
              left: 20,
              right: 20,
              bottom: 100,
              child: Obx(() {
                return Column(
                  children: [
                    // Smooth Page Indicator
                    SmoothPageIndicator(
                      controller: controller.pageController,
                      count: 3,
                      effect: ScrollingDotsEffect(
                        spacing: 8.0,
                        radius: 4.0,
                        dotWidth: 4.0,
                        dotHeight: 4.0,
                        paintStyle: PaintingStyle.fill,
                        dotColor: Colors.grey,
                        activeDotColor: AppColors.primaryBlue,
                      ),
                    ),
                    SizedBox(height: 50),
                    controller.currentPage.value == 2
                        ? SizedBox(
                                              width: double.infinity,
                                              height: 48,
                                              child: ElevatedButton(
                        onPressed: () {
                          Get.to(DashboardScreen());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "Confirm",
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: AppColors.background,
                            ),
                          ),
                        ),
                                              ),
                                            )
                        : Column(
                      children: [
                        TextFormField(
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            prefixIcon: Container(
                              padding: const EdgeInsets.only(left: 12),
                              child: CountryCodePicker(
                                onChanged: print,
                                initialSelection: 'IN',
                                favorite: ['+91', 'IN'],
                                showCountryOnly: false,
                                showOnlyCountryWhenClosed: false,
                                alignLeft: false,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(34),
                            ),
                            contentPadding:
                            EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                        SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              controller.nextPage();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryBlue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Next",
                                    style: GoogleFonts.inter(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.background,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: AppColors.background,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    )
    );
  }
}
