import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';

class WaterFlowLevelInfoScreen extends StatefulWidget {
  const WaterFlowLevelInfoScreen({super.key});

  @override
  State<WaterFlowLevelInfoScreen> createState() => _WaterFlowLevelInfoScreenState();
}

class _WaterFlowLevelInfoScreenState extends State<WaterFlowLevelInfoScreen> {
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
                  'Water Flow Level',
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
                    kWaterFlowLevelImage,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'Water flow level, also referred to as flow rate, is a measure of the volume of water that passes through a given point in a specified amount of time. It s typically expressed in liters per second (L/s), liters per minute (L/min), or cubic meters per hour (m³/h).',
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
                  'Water flow level is influenced by various factors, including the size and slope of the water source (such as a river or pipe), the hydraulic characteristics of the channel, and the presence of obstacles or constriction points.',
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
                  'In natural water bodies like rivers and streams, flow rate can vary significantly depending on factors such as rainfall, snowmelt, and seasonal changes. Consistent flow rates are crucial for maintaining healthy aquatic ecosystems, supporting aquatic life, and preserving water quality.',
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
                  'In engineered systems like water distribution networks and irrigation systems, flow rate is carefully controlled to ensure adequate water supply to consumers or crops while minimizing waste and optimizing efficiency.',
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
                  'Monitoring and managing water flow levels are essential for water resource management, flood control, agricultural irrigation, hydropower generation, and maintaining ecosystem health.',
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
                  'Balancing flow rates to meet various needs while protecting water resources and the environment is a key aspect of sustainable water management.',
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
