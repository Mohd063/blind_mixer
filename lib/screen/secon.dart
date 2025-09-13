import 'package:blind_mixer/widget/custom_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SeenEveryonePage extends StatelessWidget {
  const SeenEveryonePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: Colors.white,

      // 🔹 AppBar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Mixer",
          style: TextStyle(
            color: Colors.black,
            fontSize: width * 0.05, // responsive font
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Row(
            children: [
              Image.asset(
                "assets/icons/flash-circle.png",
                height: height * 0.03,
                width: height * 0.03,
                fit: BoxFit.contain,
              ),
              SizedBox(width: width * 0.04),
              SvgPicture.asset(
                "assets/icons/notification.svg",
                height: height * 0.03,
                width: height * 0.03,
                color: const Color(0xFF5E1053),
              ),
              SizedBox(width: width * 0.03),
            ],
          ),
        ],
      ),

      // 🔹 Body
      body: LayoutBuilder(
        builder: (context, constraints) {
          final h = constraints.maxHeight;
          final w = constraints.maxWidth;

          return Column(
            children: [
              // 🔹 Filter Row
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: w * 0.04, vertical: h * 0.015),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip("Filters",
                          isSelected: true, icon: Icons.tune, w: w, h: h),
                      SizedBox(width: w * 0.03),
                      _buildFilterChip("Age",
                          icon: Icons.arrow_drop_down_rounded, w: w, h: h),
                      SizedBox(width: w * 0.03),
                      _buildFilterChip("Height",
                          icon: Icons.arrow_drop_down_rounded, w: w, h: h),
                      SizedBox(width: w * 0.03),
                      _buildFilterChip("Habits",
                          icon: Icons.arrow_drop_down_rounded, w: w, h: h),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              // Avatar Group Image
              Center(
                child: Image.asset(
                  'assets/images/Avatar_group.png',
                  width: w * 0.6,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: h * 0.03),

              // Title
              Text(
                "You’ve seen everyone nearby",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: w * 0.045,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: h * 0.01),

              // Subtitle
              Padding(
                padding: EdgeInsets.symmetric(horizontal: w * 0.08),
                child: Text(
                  "No more profiles in your area. Check back later or expand your location to see more people.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: w * 0.035,
                    color: Colors.black54,
                  ),
                ),
              ),
              SizedBox(height: h * 0.03),

              // Adjust Location Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5E1053),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: w * 0.08,
                    vertical: h * 0.018,
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Adjust Location",
                  style: TextStyle(fontSize: w * 0.04, color: Colors.white),
                ),
              ),

              const Spacer(),
            ],
          );
        },
      ),

      // 🔹 Custom Bottom Navigation
      bottomNavigationBar: const CustomBottomNav(),
    );
  }

  // 🔹 Reusable Filter Chip
  Widget _buildFilterChip(
    String label, {
    bool isSelected = false,
    IconData? icon,
    required double w,
    required double h,
  }) {
    return Container(
      height: h * 0.045,
      padding: EdgeInsets.symmetric(horizontal: w * 0.035),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFF5E1053).withOpacity(0.08)
            : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? const Color(0xFF5E1053) : Colors.grey.shade300,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: w * 0.04, color: const Color(0xFF5E1053)),
            SizedBox(width: w * 0.015),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: w * 0.035,
              color: isSelected ? const Color(0xFF5E1053) : Colors.black87,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
