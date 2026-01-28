import 'package:flutter/material.dart';
import 'package:medica/custom_pass_field.dart';
import 'package:medica/custom_text_field.dart';
import 'package:medica/custom_button.dart';
import 'package:medica/custom_header.dart';
import 'package:medica/screens/home_screen.dart';
import 'package:medica/screens/sign_up_text.dart';
import 'package:medica/screens/signup_screen.dart';
import 'package:medica/social_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class SignInScreen extends StatelessWidget{
  const SignInScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:GestureDetector(
        onTap: (){
          FocusScope.of(context).unfocus();
        },

      child:SafeArea(child: Padding(padding: const EdgeInsetsGeometry.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Center(
            child: Column(
              children:  [
                SizedBox(height:29.h),
                CustomHeader(Title: 'Welcome',

                )
              ],
            ),
          ),

             SizedBox(height: 42.h),

             Text("Sign In", style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 26.sp,
              color: Color(0xff000000)

              ),
            ),

             SizedBox(height: 25.h),

            Text(
              "Korem ipsum dolor sit amet, consectetur adipiscing elit.",
              textAlign: TextAlign.start,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 18.sp,
                color: Color(0xff858585),
              ),
            ),

            SizedBox(height: 62.h),

            Text("E-mail",style: TextStyle(fontWeight: FontWeight.w600,
            fontSize: 22.sp, color: Color(0xff000000)),),

            SizedBox(height: 18.h,),

            const CustomTextField(hintText:
            "Enter Your Email"),

             SizedBox(height: 26.h),
            
            Text("Password",style: TextStyle(fontWeight: FontWeight.w600,
            fontSize: 22.sp)
            ),

             SizedBox(height: 18.h),

             CustomPasswordField(hintText:"Enter Your Password"),
            SizedBox(height: 16.h),

            Align(alignment:.centerRight,
            child: GestureDetector(
              onTap: (){

              },
              child: Text("Forget Password?",
              style: TextStyle(fontWeight: FontWeight.w600,
              fontSize: 18.sp),),
            ),),

            SizedBox(height:75.h),
            
            CustomButton(text: "Sign In", onPressed:(){
              FocusScope.of(context).unfocus();
              
              Navigator.pushReplacement(context, MaterialPageRoute(builder:(_)=>const HomeScreen())
              );
              },
            ),

            SizedBox(height: 29.h),


             Center(
              child: Text("OR",style: TextStyle(fontWeight: FontWeight.w700,
                  fontSize:22.sp, color: Color(0xff858585) ),)
            ),

            SizedBox(height: 19.h),


             SocialIcons(),

            SizedBox(height:38.h),
            
            CustomSignUpText(onTap: (){
              Navigator.push(context,MaterialPageRoute(builder:(_)=>const SignupScreen()
              )
              );
            }, Sign: 'Sign UP',
            )
          ],
        ),
      ),
      )
      ),
      )
    );
  }
}