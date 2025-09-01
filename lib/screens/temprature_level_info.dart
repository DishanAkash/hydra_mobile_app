import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';

class TemperatureLevelInfoScreen extends StatefulWidget {
  const TemperatureLevelInfoScreen({super.key});

  @override
  State<TemperatureLevelInfoScreen> createState() => _TemperatureLevelInfoScreenState();
}

class _TemperatureLevelInfoScreenState extends State<TemperatureLevelInfoScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
                  'Temperature Level',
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
                    kTemperatureLevelImage,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'The temperature of drinking water can influence its palatability and suitability for consumption. While there s no specific temperature range universally defined as "healthy" for drinking water, cool to lukewarm temperatures are generally preferred by most people',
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
                  'Cold water, typically around 4-15°C (39-59°F), is often considered refreshing and is commonly preferred for drinking. It can be particularly refreshing during hot weather or after physical activity.',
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
                  'Lukewarm water, around 15-25°C (59-77°F), is also generally acceptable for drinking. Some people find it more pleasant to drink than very cold water, especially in colder climates or during cooler seasons.',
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
                  'Extreme temperatures, such as very hot or boiling water, are not typically considered suitable for drinking directly due to the risk of burns and scalds.',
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
                  'However, boiling water is commonly used as a method of purification to kill harmful bacteria and pathogens.',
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
                  'In summary, while there s no specific temperature range designated as "healthy" for drinking water, cool to lukewarm temperatures are generally preferred for comfort and palatability',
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
                  'Its important to avoid extreme temperatures that could pose safety risks or discomfort.',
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
