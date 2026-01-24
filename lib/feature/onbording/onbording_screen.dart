import 'package:docdoc/core/theming/style.dart';
import 'package:docdoc/feature/onbording/widgets/doc_logo_and_named.dart';
import 'package:docdoc/feature/onbording/widgets/doctor_image_text.dart';
import 'package:docdoc/feature/onbording/widgets/get_started_bottom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnbordingScreen extends StatelessWidget {
  const OnbordingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(top: 30.h, bottom: 30.h),
            child: Column(
              children: [
                const DocLogoAndNamed(),
                SizedBox(height: 30.h),
                const DoctorImageText(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.h),
                  child: Column(
                    children: [
                      Text(
                        "Manage and schedule all of your medical appointments easily with Docdoc to get a new experience.,",
                        textAlign: TextAlign.center,
                        style: TextStyles.font13grayregular,
                      ),
                      SizedBox(height: 30.h),
                      const GetStartedBottom(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
