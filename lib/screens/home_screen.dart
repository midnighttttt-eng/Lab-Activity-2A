import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mprog/constants.dart';
import 'package:dizon_mprog/screens/newsfeed_screen.dart';
import 'package:dizon_mprog/screens/notification_screen.dart';
import 'package:dizon_mprog/screens/profile_screen.dart';
import 'package:dizon_mprog/widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();
  final List<String> _titles = [appName, 'Notifications', 'Profile'];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _roundIcon(IconData icon) {
    return Container(
      margin: const EdgeInsets.only(left: 8),
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: fbCardColor,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 20, color: fbTextColorWhite),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fbDarkPrimary,
      appBar: AppBar(
        backgroundColor: fbDarkPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 16,
        title: CustomText(
          text: _titles[_selectedIndex],
          fontSize: ScreenUtil().setSp(26),
          color: _selectedIndex == 0 ? fbLightPrimary : fbTextColorWhite,
          fontWeight: FontWeight.w800,
        ),
        actions: [
          if (_selectedIndex == 0) ...[
            _roundIcon(Icons.search),
            _roundIcon(Icons.chat_bubble_outline_rounded),
          ],
          const SizedBox(width: 12),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: fbBorder),
        ),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        children: const [
          NewsfeedScreen(),
          NotificationScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: fbBorder)),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          backgroundColor: fbDarkPrimary,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: fbLightPrimary,
          unselectedItemColor: fbTextMuted,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          onTap: (index) {
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
            );
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined),
              activeIcon: Icon(Icons.notifications_rounded),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}