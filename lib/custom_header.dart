import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomHeader extends StatelessWidget {
  final String Title ;
  const CustomHeader({super.key, required this.Title});



  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 40.h, 20.w, 20.h),
      child:  Center(child: Text(Title,
        style: TextStyle(
          color: Color(0xff0B8FAC),
          fontSize: 26.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      ),
    );
  }
}
