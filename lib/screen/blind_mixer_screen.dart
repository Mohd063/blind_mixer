import 'package:blind_mixer/widget/custom_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BlindMixerScreen extends StatelessWidget {
  const BlindMixerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    // Responsive font scaling
    double scaleText(double fontSize) => fontSize * width / 375; // base width 375

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.015),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// --- Top Bar ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Blind Mixer",
                    style: TextStyle(
                      fontSize: scaleText(22),
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  Row(
                    children: [
                      Image.asset(
                        "assets/icons/flash-circle.png",
                        height: height * 0.035,
                        width: height * 0.035,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(width: width * 0.04),
                      SvgPicture.asset(
                        "assets/icons/notification.svg",
                        height: height * 0.035,
                        width: height * 0.035,
                        color: Color(0xFF6A1B9A),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: height * 0.03),

              /// --- Illustration Image ---
              Center(
                child: Image.asset(
                  "assets/images/image71.png",
                  height: height * 0.3,
                  fit: BoxFit.contain,
                ),
              ),

              SizedBox(height: height * 0.045),

              /// --- Title + Subtitle ---
              Text(
                "Upcoming Blind Date",
                style: TextStyle(
                  fontSize: scaleText(22),
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: height * 0.008),
              Text(
                "Let Mixer surprise you with a match.",
                style: TextStyle(
                  fontSize: scaleText(15),
                  color: Colors.black54,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: height * 0.035),

              /// --- Date Box ---
              Container(
                padding: EdgeInsets.symmetric(horizontal: width * 0.035, vertical: height * 0.012),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Color(0xFFFFEFF0), width: 1.5),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.calendar_today, size: scaleText(16), color: Color(0xFF5E1053)),
                    SizedBox(width: width * 0.015),
                    Text(
                      "September 28 - 10 PM",
                      style: TextStyle(
                        fontSize: scaleText(16),
                        color: Color(0xFF44464B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.02),

              Divider(
                thickness: 1,
                height: height * 0.04,
                color: Color(0xFFFFEFF0),
              ),

              SizedBox(height: height * 0.055),

              /// --- Options Row ---
              Wrap(
                alignment: WrapAlignment.center,
                spacing: width * 0.02,
                children: [
                  Text("Sign Up", style: TextStyle(fontSize: scaleText(15), color: Color(0xFF6A1B9A))),
                  Text("•", style: TextStyle(color: Colors.grey)),
                  Text("Smart Match", style: TextStyle(fontSize: scaleText(15), color: Color(0xFF6A1B9A))),
                  Text("•", style: TextStyle(color: Colors.grey)),
                  Text("Blind Date", style: TextStyle(fontSize: scaleText(15), color: Color(0xFF5E1053))),
                ],
              ),

              SizedBox(height: height * 0.035),

              /// --- Button ---
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF5E1053),
                    padding: EdgeInsets.symmetric(vertical: height * 0.022),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {},
                  icon: Icon(Icons.assignment_outlined, color: Colors.white, size: scaleText(20)),
                  label: Text(
                    "Fill out the Form",
                    style: TextStyle(
                      fontSize: scaleText(16),
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}
