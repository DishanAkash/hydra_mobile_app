import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/screens/loging_screen.dart';
import 'package:hydra/widgets/custom_submit_button.dart';
import 'package:video_player/video_player.dart';

class StartPage extends StatefulWidget {
  const StartPage({Key? key}) : super(key: key);

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/background_video.mp4')
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized
        setState(() {});
        _controller.play();
        _controller.setLooping(true); // Loop the video
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _controller.value.isInitialized
              ? SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            ),
          )
              : Container(), // You can replace Container() with any loading indicator if needed
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  kLogoImage,
                ),
                Text(
                  'HYDRA',
                  style: GoogleFonts.inter(
                    color: kWhite,
                    fontSize: 60,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  'Dive into Hydra Real-Time Water ',
                  style: GoogleFonts.inter(
                    color: kWhite,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Quality Monitoring.',
                  style: GoogleFonts.inter(
                    color: kWhite,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: kHorizontalPadding,
                vertical: kVerticalPadding,
              ),
              child:       Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomSubmitButton(
                    title: 'Get Started',
                    color: kWhite,
                    titleColor: kBlack,
                    onTap: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoggingScreen(),
                        ),
                      );

                    },
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Text(
                    'Tap “Get Started” to Sign up to the Hydra.',
                    style: GoogleFonts.inter(
                      color: kWhite,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}
