import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:medica/custom_button.dart' show CustomButton;
import 'package:medica/custom_pass_field.dart';
import 'package:medica/custom_text_field.dart';
import 'package:medica/screens/sign_up_text.dart';
import 'package:medica/social_icons.dart';
import '../custom_header.dart';

  class SignupScreen extends StatelessWidget {
    const SignupScreen({super.key});


    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(21),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomHeader(Title: "Create New Account"),
              
                  SizedBox(height: 42.h),
              
                  Text("Full Name", style: TextStyle(fontSize: 22.sp, fontWeight:FontWeight.bold),),
              
                  SizedBox(height: 16.h),
              
                  CustomTextField(hintText: "Enter Your Full Name"),
              
                  SizedBox(height: 20.h),
              
                  Text("Password",style: TextStyle(fontSize: 22.sp, fontWeight:FontWeight.bold),),
              
                  SizedBox(height: 19.h,),
              
                  CustomPasswordField(hintText: "Enter Your Password"),
              
                  SizedBox(height: 19.h,),
              
                  Text("Email", style:  TextStyle(fontWeight: FontWeight.bold, fontSize: 22.sp),),
              
                  SizedBox(height: 19.h,),
              
                  CustomTextField(hintText: "Enter Your Email"),
              
                  SizedBox(height: 19.h,),
              
                  Text("Mobile Number", style: TextStyle(fontSize: 22.sp,fontWeight:FontWeight.bold)),
              
                  SizedBox(height: 19.h,),
              
                  CustomTextField(hintText: "Enter Your Phone Number"),

                  SizedBox(height: 40.h,),

                  CustomButton(text: 'Sign Up', onPressed: () {
                    Navigator.pop(context);
                  },),

                  SizedBox(height: 29.h,),

                  SocialIcons(),

                  SizedBox(height: 38.h,),

                  CustomSignUpText(onTap: (){
                    Navigator.pop(context);
                  }, Sign: "Sign In",),

                ],
              ),
            ),
          ),
        ),
      );
    }
  }
