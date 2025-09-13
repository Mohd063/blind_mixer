import 'package:flutter/material.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: width * 0.05, // responsive size
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Edit Profile",
          style: TextStyle(
            color: Colors.black,
            fontSize: width * 0.045, // responsive text
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.remove_red_eye_outlined,
              color: Colors.black,
              size: width * 0.055,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------- Profile Photos ----------
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              crossAxisSpacing: width * 0.025,
              mainAxisSpacing: width * 0.025,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildProfileImage(
                  "https://randomuser.me/api/portraits/men/1.jpg",
                  isMain: true,
                ),
                _buildProfileImage(
                    "https://randomuser.me/api/portraits/men/2.jpg"),
                _buildProfileImage(
                    "https://randomuser.me/api/portraits/men/3.jpg"),
                _buildProfileImage(
                    "https://randomuser.me/api/portraits/men/4.jpg"),
                _buildProfileImage(
                    "https://randomuser.me/api/portraits/men/5.jpg"),
                _buildProfileImage(
                    "https://randomuser.me/api/portraits/men/6.jpg"),
              ],
            ),

            SizedBox(height: height * 0.025),

            // ---------- Section Title ----------
            Text(
              "Your details",
              style: TextStyle(
                fontSize: width * 0.045,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),

            SizedBox(height: height * 0.015),

            // ---------- Detail Items ----------
            _buildListItem(Icons.person_outline, "About me (Bio)", width),
            _buildListItem(Icons.favorite_border, "What are you looking for?", width),
            _buildListItem(Icons.female, "Gender", width),
            _buildListItem(Icons.cake_outlined, "Birthday (Age)", width),
            _buildListItem(Icons.height, "Height", width),
            _buildListItem(Icons.people_outline, "Interested in?", width),
            _buildListItem(Icons.wc, "Sexuality", width),
            _buildListItem(Icons.link, "Relationship", width),
            _buildListItem(Icons.group_outlined, "Ethnicity", width),
            _buildListItem(Icons.child_care_outlined, "Kids", width),
            _buildListItem(Icons.local_bar_outlined, "Drinking", width),
            _buildListItem(Icons.smoking_rooms_outlined, "Smoking", width),
            _buildListItem(Icons.grass, "Marijuana", width),
            _buildListItem(Icons.temple_buddhist, "Religious Beliefs", width),
            _buildListItem(Icons.flag_outlined, "Political Views", width),
            _buildListItem(Icons.star_border, "Interest and Hobbies", width),
            _buildListItem(Icons.diamond_outlined, "Values & Lifestyle", width),

            SizedBox(height: height * 0.03),

            // ---------- Bottom Card ----------
            Container(
              width: width,
              padding: EdgeInsets.all(width * 0.04),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8FB),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  SizedBox(height: height * 0.03),
                  Text(
                    "Discover your Perfect Match",
                    style: TextStyle(
                      fontSize: width * 0.048,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: height * 0.015),

                  // --- Circle Images Row ---
                  Center(
                    child: Image.asset(
                      'assets/images/Avatar_group.png',
                      width: width * 0.45,
                      fit: BoxFit.contain,
                    ),
                  ),

                  SizedBox(height: height * 0.04),

                  // --- Button ---
                  SizedBox(
                    width: double.infinity,
                    height: height * 0.055,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5E1053),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: Text(
                        "Take the quiz again",
                        style: TextStyle(
                          fontSize: width * 0.038,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.025),
                ],
              ),
            ),
            SizedBox(height: height * 0.025),
          ],
        ),
      ),
    );
  }

  // ---------- Profile Image Widget ----------
  static Widget _buildProfileImage(String url, {bool isMain = false}) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            url,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        Positioned(
          top: 6,
          right: 6,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.black54,
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(3),
            child: const Icon(
              Icons.close,
              size: 14,
              color: Colors.white,
            ),
          ),
        ),
        if (isMain)
          Positioned(
            top: 6,
            left: 6,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Main",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }

  // ---------- List Item Widget ----------
  static Widget _buildListItem(IconData icon, String title, double width) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          minVerticalPadding: 0,
          leading: Icon(icon, color: Colors.black, size: width * 0.055),
          title: Text(
            title,
            style: TextStyle(
              fontSize: width * 0.042,
              color: Colors.black,
              fontWeight: FontWeight.w400,
            ),
          ),
          trailing: Icon(Icons.chevron_right,
              color: Colors.grey, size: width * 0.06),
          onTap: () {},
        ),
        const Divider(height: 10),
      ],
    );
  }
}
