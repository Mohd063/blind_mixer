import 'package:flutter/material.dart';

class MixerScreenp1 extends StatelessWidget {
  const MixerScreenp1({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size; // responsive size

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.2, 0.4],
            colors: [
              Color(0xFFFFF4E4),
              Color(0xFFFFFFFF),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.05,
                vertical: size.height * 0.02,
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
                          fontSize: size.width * 0.055,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.close,
                            color: Colors.grey, size: 26),
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.02),

                  // 🔹 Heading
                  Text(
                    "Level Up Your Mixer Experience",
                    style: TextStyle(
                      fontSize: size.width * 0.045,
                      fontWeight: FontWeight.bold,
                      foreground: Paint()
                        ..shader = const LinearGradient(
                          colors: [Color(0xFF8B5E00), Color(0xFFD4A017)],
                        ).createShader(const Rect.fromLTWH(0, 0, 200, 70)),
                    ),
                  ),
                  SizedBox(height: size.height * 0.025),

                  Text(
                    "Select a plan",
                    style: TextStyle(
                      fontSize: size.width * 0.038,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: size.height * 0.02),

                  // 🔹 Plan Cards
                  Row(
                    children: [
                      Expanded(
                        child: _planCard(
                          title: "Mixer",
                          price: "\$24.99",
                          subtitle: "All of the below",
                          borderColor: const Color(0xFFE0E0E0),
                          priceColor: const Color(0xFF8B5E00),
                          imagePath: 'assets/images/image_868.png',
                        ),
                      ),
                      SizedBox(width: size.width * 0.04),
                      Expanded(
                        child: _planCard(
                          title: "Mixer VIP",
                          price: "\$99.99",
                          subtitle: "Mixer + VIP seating,\nfood & beverages",
                          borderColor: const Color(0xFFFFE5BE),
                          priceColor: const Color(0xFF8B5E00),
                          imagePath: 'assets/images/image_873.png',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.07),

                  // 🔹 Features Section
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(size.width * 0.05),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: const Color(0xFFD4A017), width: 1.2),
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
                            SizedBox(height: size.height * 0.015),
                            _buildFeature("Unlimited Likes"),
                            _buildFeature("See who liked you"),
                            _buildFeature("Find people with wide range"),
                            _buildFeature("Access to events"),
                            _buildFeature("VIP seating, food & beverages"),
                          ],
                        ),
                      ),

                      // 🔹 Floating Label (VIP text)
                      Positioned(
                        top: -14,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.05,
                              vertical: size.height * 0.006,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                  color: const Color(0xFFD4A017), width: 1),
                              color: Colors.white,
                            ),
                            child: Text(
                              "Included with Mixer VIP",
                              style: TextStyle(
                                fontSize: size.width * 0.032,
                                color: Colors.black87,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.06),

                  // 🔹 Continue Button
                  Container(
                    width: double.infinity,
                    padding:
                        EdgeInsets.symmetric(vertical: size.height * 0.02),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFD4A017), Color(0xFF8B5E00)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/images/image_868_(1).png',
                            height: size.height * 0.035,
                            width: size.height * 0.035,
                            color: Colors.white,
                          ),
                          SizedBox(width: size.width * 0.02),
                          Text(
                            "Continue – \$99.99 total",
                            style: TextStyle(
                              fontSize: size.width * 0.043,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFFFDFAF6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: size.height * 0.025),

                  // 🔹 Disclaimer
                  Text(
                    "By continuing, you agree to be charged, with auto-renewal until canceled in App Store settings, under Mixer’s Terms.",
                    style: TextStyle(
                      fontSize: size.width * 0.03,
                      color: Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: size.height * 0.02),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Plan Card
  static Widget _planCard({
    required String title,
    required String price,
    required String subtitle,
    required Color borderColor,
    required Color priceColor,
    required String imagePath,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: 1.5),
        color: const Color(0xFFFDFAF6),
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
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
              Image.asset(imagePath, height: 28, width: 28),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            price,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: priceColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // 🔹 Features
  static Widget _buildFeature(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          const Icon(Icons.check, color: Color(0xFFD4A017), size: 18),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
