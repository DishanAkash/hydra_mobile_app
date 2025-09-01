import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/screens/home_screen.dart';
import 'package:hydra/screens/parameters_screen.dart';
import 'package:hydra/screens/user_profile.dart';
import 'package:hydra/size_config.dart';

class DashBordScreen extends StatefulWidget {
  const DashBordScreen({super.key});

  @override
  State<DashBordScreen> createState() => _DashBordScreenState();
}

class _DashBordScreenState extends State<DashBordScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const HomeScreen(),
    const ParameterScreen(),
    const UserProfileScreen(),
  ];

  // final List<PreferredSizeWidget> _appBars = [
  //   const HomeScreenAppBar(),
  //   const WorkScreenAppBar(),
  //   const AlertScreenAppBar(),
  //   const ProfileScreenAppBar(),
  // ];
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      // appBar: _appBars[_currentIndex],
      body: SafeArea(
        child: _screens[_currentIndex],
      ),
      bottomNavigationBar: BottomAppBar(
        surfaceTintColor: kWhite,
        color: kWhite,
        shadowColor: kWhite,
        elevation: 5,
        height: 62,
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            GestureDetector(
              onTap: () {
                setState(() {
                  _currentIndex = 0;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    kHomeIcon,
                    width: 20,
                    color: _currentIndex == 0 ? kLightBlue : kDarkBlue,
                  ),
                  Text(
                    'Home',
                    style: GoogleFonts.inter(
                      color: _currentIndex == 0 ? kLightBlue : kDarkBlue,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  _currentIndex = 1;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    kParameterIcon,
                    width: 20,
                    color: _currentIndex == 1 ? kLightBlue : kDarkBlue,
                  ),
                  Text(
                    'Information',
                    style: GoogleFonts.inter(
                      color: _currentIndex == 1 ? kLightBlue : kDarkBlue,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  _currentIndex = 2;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    kUserIcon,
                    width: 20,
                    color: _currentIndex == 2 ? kLightBlue : kDarkBlue,
                  ),
                  Text(
                    'User Profile',
                    style: GoogleFonts.inter(
                      color: _currentIndex == 2 ? kLightBlue : kDarkBlue,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
