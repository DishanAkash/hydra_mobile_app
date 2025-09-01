import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';

class PHInformationScreen extends StatefulWidget {
  const PHInformationScreen({super.key});

  @override
  State<PHInformationScreen> createState() => _PHInformationScreenState();
}

class _PHInformationScreenState extends State<PHInformationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        showTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: kHorizontalPadding,
            vertical: kVerticalPadding,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'pH Level',
                  style: GoogleFonts.inter(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Center(
                  child: Image.asset(
                    kPhLevelImage,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'The pH level of water is a measure of its acidity or alkalinity. Its a scale ranging from 0 to 14, where 7 is considered neutral. Below 7 indicates acidity, and above 7 indicates alkalinity.',
                  style: GoogleFonts.inter(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  'Pure water has a neutral pH of 7. However, the pH of natural water bodies can vary due to dissolved minerals and gases. Factors like pollution, industrial runoff, or natural processes can influence water pH, affecting aquatic life and ecosystems.',
                  style: GoogleFonts.inter(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  'Maintaining a balanced pH is crucial for the health of aquatic environments and for safe human consumption',
                  style: GoogleFonts.inter(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
