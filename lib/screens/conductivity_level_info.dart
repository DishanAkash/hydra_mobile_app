import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';

class ConductivityLevelInfoScreen extends StatefulWidget {
  const ConductivityLevelInfoScreen({super.key});

  @override
  State<ConductivityLevelInfoScreen> createState() => _ConductivityLevelInfoScreenState();
}

class _ConductivityLevelInfoScreenState extends State<ConductivityLevelInfoScreen> {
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
                  'Conductivity Level',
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
                    kConductivityLevelImage,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'Conductivity is a measure of a water sample s ability to conduct electrical current, which is influenced by the concentration of dissolved ions, such as salts and minerals. ',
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
                  'Its typically measured in microsiemens per centimeter (µS/cm) or millisiemens per centimeter (mS/cm)',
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
                  'Water with high conductivity tends to have a higher concentration of dissolved ions and is thus more conductive. This can be due to factors like dissolved salts from rock weathering, agricultural runoff, or industrial effluents',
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
                  'Low conductivity water typically has fewer dissolved ions and is less conductive. This might be the case in areas with minimal human activity or in regions with soft water sources.',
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
                  'Conductivity is often used as an indicator of water quality, as it can reflect the presence of dissolved contaminants and salts.',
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
                  'High conductivity levels may indicate pollution or the presence of harmful substances, while low conductivity levels could suggest purer water.',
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
