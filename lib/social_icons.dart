import 'package:flutter/material.dart';
import 'package:medica/screens/home_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SocialIcons extends StatelessWidget {
  const SocialIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _SocialIcon(
          imagePath: 'assets/images/facebook.png',
          onTap: () async {
            FocusScope.of(context).unfocus();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              ),
            );
          },
        ),
         SizedBox(width: 20.w),
        _SocialIcon(
          imagePath: 'assets/images/google.png',
          onTap: () async {
            FocusScope.of(context).unfocus();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              ),
            );
          },
        ),
      ],
    );
  }
}
class _SocialIcon extends StatelessWidget {
  final String imagePath;
  final VoidCallback onTap;

  const _SocialIcon({
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 24.r,
        backgroundColor: Colors.white,
        child: Image.asset(
          imagePath,
          width: 24.w,
        ),
      ),
    );
  }
}
