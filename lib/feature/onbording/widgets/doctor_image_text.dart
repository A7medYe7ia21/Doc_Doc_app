import 'package:docdoc/core/theming/style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DoctorImageText extends StatelessWidget {
  const DoctorImageText({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset('assets/svg/lowlogo.svg'),
        Container(
          foregroundDecoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.white.withOpacity(0.0)],
              begin: AlignmentGeometry.bottomCenter,
              end: AlignmentGeometry.topCenter,
              stops: const [
                0.14,
                0.4,
              ], // لو انت مدي ف الكالرز فوق لونين هتدي برضوا هنا قيمتين,عشان احدد الجردينت هييقف فين
            ),
          ),
          child: Image.asset("assets/images/doctor.png"),
        ),
        Positioned(
          bottom: 30,
          left: 0,
          right: 0,
          child: Text(
            "Best Doctor \n Appointment App",
            textAlign: TextAlign.center,
            style: TextStyles.font32Bluebold.copyWith(height: 1.4),
          ),
        ),
      ],
    );
  }
}
