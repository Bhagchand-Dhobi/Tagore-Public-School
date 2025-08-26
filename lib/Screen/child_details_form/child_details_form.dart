import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tagore_public_school/app_colors/app_colors.dart';

class ChildDetailsForm extends StatefulWidget {
  const ChildDetailsForm({super.key});

  @override
  State<ChildDetailsForm> createState() => _ChildDetailsFormState();
}

class _ChildDetailsFormState extends State<ChildDetailsForm> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: InkWell(
          onTap: (){
            Get.back();
          },
            child: Icon(Icons.arrow_back_ios_new_rounded)),
        title: Text(
          "Child Detail",
          style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w400),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.withOpacity(.4), height: 1),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("First Name",style: GoogleFonts.inter(fontSize: 18,fontWeight: FontWeight.w400,color: Colors.black),),
              SizedBox(height: 5,),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Sunny",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(color: Colors.grey,width: 3), // For normal state
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(color: Colors.grey, width: 3), // For focused state
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Text("Last Name",style: GoogleFonts.inter(fontSize: 18,fontWeight: FontWeight.w400,color: Colors.black),),
              SizedBox(height: 5,),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Sharma",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(color: Colors.grey,width: 3), // For normal state
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(color: Colors.grey, width: 3), // For focused state
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Text("Photo",style: GoogleFonts.inter(fontSize: 18,fontWeight: FontWeight.w400,color: Colors.black),),
              SizedBox(height: 5,),
              TextFormField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(vertical: 6),
                  prefix: Padding(
                    padding: const EdgeInsets.only(left: 16.0,top: 5),
                    child: Image.asset("assets/images/prefix_image.png",height: 30,width: 30),
                  ),
                  suffix: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: IntrinsicWidth(
                      child: Row(
                        children: [
                          Icon(Icons.camera),
                          SizedBox(width: 5,),
                          Icon(Icons.browse_gallery_rounded),
                        ],
                      ),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(color: Colors.grey,width: 3), // For normal state
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(color: Colors.grey, width: 3), // For focused state
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Text("Class",style: GoogleFonts.inter(fontSize: 18,fontWeight: FontWeight.w400,color: Colors.black),),
              SizedBox(height: 5,),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "VIIth",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(color: Colors.grey,width: 3), // For normal state
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(color: Colors.grey, width: 3), // For focused state
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Text("Section",style: GoogleFonts.inter(fontSize: 18,fontWeight: FontWeight.w400,color: Colors.black),),
              SizedBox(height: 5,),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "C",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(color: Colors.grey,width: 3), // For normal state
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(color: Colors.grey, width: 3), // For focused state
                  ),
                ),
              ),
          SizedBox(height: 120),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(onPressed: (){
              Get.back();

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
          )
            ],
          ),
        ),
      ),

    );
  }
}
