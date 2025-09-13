import 'package:blind_mixer/screen/MixerPlansPage.dart';
import 'package:blind_mixer/screen/MixerPlansPageVip.dart';
import 'package:blind_mixer/screen/blind_mixer_screen.dart';
import 'package:blind_mixer/screen/edit_profile_screen.dart';
import 'package:blind_mixer/screen/secon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';


class CustomBottomNav extends StatefulWidget {
  const CustomBottomNav({super.key});

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  int _currentIndex = 0;

  void _onItemTapped(int index) {
    
    setState(() => _currentIndex = index);
    
    if(index==0){
   Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>BlindMixerScreen()),
      );
}
    if(index==1){
   Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>MixerScreenp()),
      );
}

    if(index==2){
   Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>MixerScreenp1()),
      );
}
if(index==3){
   Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>SeenEveryonePage()),
      );
}
    if (index == 4) {
      // 👇 Navigate to Profile Screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>EditProfileScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80, // desired height
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        iconSize: 25,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/icons/radar-2.svg",
              height: 25,
              color: _currentIndex == 0 ? Colors.purple : Colors.grey,
            ),
            label: "Radar",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/Iconography.png",
              height: 25,
              color: _currentIndex == 1 ? Colors.purple : Colors.grey,
            ),
            label: "Calendar",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage("assets/icons/g51.png"),
              size: 25,
              color: _currentIndex == 2 ? Colors.purple : Colors.grey,
            ),
            label: "Heart",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/icons/eye.svg",
              height: 25,
              color: _currentIndex == 3 ? Colors.purple : Colors.grey,
            ),
            label: "Clock",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage("assets/icons/profile-circle.png"),
              size: 25,
              color: _currentIndex == 4 ? Colors.purple : Colors.grey,
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
