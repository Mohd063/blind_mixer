import 'package:flutter/material.dart';

class MixerScreenp extends StatelessWidget {
  const MixerScreenp({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.2, 0.4],
            colors: [
              Color(0xFFFDF4FA),
              Color(0xFFFFFFFF),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.045,
              vertical: height * 0.015,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔹 Top Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Mixer",
                      style: TextStyle(
                        fontSize: width * 0.055,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.close,
                          color: Colors.grey, size: width * 0.07),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.012),

                // 🔹 Heading
                Text(
                  "Level Up Your Mixer Experience",
                  style: TextStyle(
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF880078),
                  ),
                ),
                SizedBox(height: height * 0.02),

                Text(
                  "Select a plan",
                  style: TextStyle(
                    fontSize: width * 0.038,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: height * 0.018),

                // 🔹 Equal Height Plan Cards
                IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(
                        child: _planCard(
                          width: width,
                          title: "Mixer",
                          price: "\$24.99",
                          subtitle: "All of the below",
                          icon: Icons.favorite,
                          iconColor: const Color(0xFF5E1053),
                          borderColor: const Color(0xFFED4E8E),
                          priceColor: const Color(0xFF5E1053),
                          imagePath: 'assets/images/image_868.png',
                        ),
                      ),
                      SizedBox(width: width * 0.04),
                      Expanded(
                        child: _planCard(
                          width: width,
                          title: "Mixer VIP",
                          price: "\$99.99",
                          subtitle: "All 3 + VIP seating,\nfood, and beverages",
                          icon: Icons.star,
                          iconColor: const Color(0xFFA16000),
                          borderColor: const Color(0xFFE0E0E0),
                          priceColor: const Color(0xFFA16000),
                          imagePath: 'assets/images/image_873.png',
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.08),

                // 🔹 Features Section
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(width * 0.04),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFEAB8CB), width: 1.5),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: height * 0.015),
                          _buildFeature("Unlimited Likes", width),
                          _buildFeature("See who liked you", width),
                          _buildFeature("Find people with wide range", width),
                          _buildFeature("Access to events", width),
                        ],
                      ),
                    ),

                    // Floating Label
                    Positioned(
                      top: -height * 0.02,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: width * 0.04, vertical: height * 0.007),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: const Color(0xFFEAB8CB), width: 1),
                            color: Colors.white,
                          ),
                          child: Text(
                            "Included with Mixer VIP",
                            style: TextStyle(
                              fontSize: width * 0.032,
                              color: const Color(0xFF5A5A5A),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // 🔹 Continue Button
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: height * 0.02),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF880078),
                        Color(0xFFE50034),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.bottomRight,
                      stops: [0.45, 1.0],
                    ),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'assets/images/image_868_(1).png',
                          height: height * 0.035,
                          width: height * 0.035,
                          color: Colors.white,
                        ),
                        SizedBox(width: width * 0.02),
                        Text(
                          "Continue – \$24.99 total",
                          style: TextStyle(
                            fontSize: width * 0.045,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),

                // 🔹 Disclaimer
                Text(
                  "By continuing, you agree to be charged, with auto-renewal until canceled in App Store settings, under Mixer’s Terms.",
                  style: TextStyle(
                    fontSize: width * 0.028,
                    color: Colors.black54,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: height * 0.015),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Reusable Plan Card Widget
  static Widget _planCard({
    required double width,
    required String title,
    required String price,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color borderColor,
    required Color priceColor,
    required String imagePath,
  }) {
    return Container(
      padding: EdgeInsets.all(width * 0.04),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: 2),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: width * 0.045,
                  color: Colors.black,
                ),
              ),
              Image.asset(
                imagePath,
                height: width * 0.08,
                width: width * 0.08,
              ),
            ],
          ),
          SizedBox(height: width * 0.02),
          Text(
            price,
            style: TextStyle(
              fontSize: width * 0.06,
              fontWeight: FontWeight.bold,
              color: priceColor,
            ),
          ),
          SizedBox(height: width * 0.015),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: width * 0.032,
              color: Colors.black54,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  // 🔹 Features
  static Widget _buildFeature(String text, double width) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: width * 0.015),
      child: Row(
        children: [
          const Icon(Icons.check, color: Color(0xFF880078), size: 18),
          SizedBox(width: width * 0.02),
          Text(
            text,
            style: TextStyle(
              fontSize: width * 0.038,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
