import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';

class TurbidityLevelInfoScreen extends StatefulWidget {
  const TurbidityLevelInfoScreen({super.key});

  @override
  State<TurbidityLevelInfoScreen> createState() => _TurbidityLevelInfoScreenState();
}

class _TurbidityLevelInfoScreenState extends State<TurbidityLevelInfoScreen> {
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
                  'Turbidity Level',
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
                    kNtuLevelImage,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'Turbidity refers to the cloudiness or haziness of water caused by suspended particles such as sediment, algae, or organic matter. It is measured in Nephelometric Turbidity Units (NTU).',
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
                  'In natural bodies of water, healthy turbidity levels typically range from 1 to 10 NTU, allowing for some natural variation due to factors like rainfall and seasonal changes. This level supports aquatic ecosystems by providing habitat and trapping nutrients.',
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
                  'In drinking water, the Environmental Protection Agency (EPA) recommends turbidity levels below 1 NTU for optimal clarity and effective treatment. High turbidity in drinking water can indicate the presence of harmful pathogens and interfere with disinfection processes, potentially compromising public health.Unhealthy turbidity levels, typically above 10 NTU, can negatively impact aquatic environments. ',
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
                  'Excessive turbidity reduces light penetration, inhibiting photosynthesis in plants and disrupting the food chain. It can also clog fish gills, affecting their respiration and overall health. High turbidity often indicates excessive sedimentation, which can smother aquatic habitats and degrade water quality.',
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
                  'Monitoring turbidity is crucial for assessing water quality, ensuring safe drinking water, and preserving the health of aquatic ecosystems. Maintaining turbidity within acceptable ranges is essential for both ecological health and human well-being.',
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
