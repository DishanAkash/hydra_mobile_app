import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';

class TDSInformationScreen extends StatefulWidget {
  const TDSInformationScreen({super.key});

  @override
  State<TDSInformationScreen> createState() => _TDSInformationScreenState();
}

class _TDSInformationScreenState extends State<TDSInformationScreen> {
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
                  'Total Dissolved Solids Level (TDS)',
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
                    kTdsLevelImage,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'Total Dissolved Solids (TDS) refers to the combined content of inorganic and organic substances dissolved in water. These can include minerals, salts, metals, and other substances. TDS is typically measured in milligrams per liter (mg/L) or parts per million (ppm).',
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
                  'The ideal TDS level for drinking water varies depending on factors such as its source and intended use. Generally, TDS levels below 500 mg/L are considered acceptable for drinking water, with levels between 300 and 500 mg/L being common in groundwater sources.',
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
                  'However, higher TDS levels can still be safe to drink depending on the specific mineral composition and local standards.High TDS levels can affect water taste, appearance, and overall quality. Water with elevated TDS may taste salty or bitter and could leave residue or scale on fixtures and surfaces. ',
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
                  'Additionally, high TDS can indicate the presence of potentially harmful contaminants, such as lead or arsenic, especially in regions with industrial pollution or geological factors contributing to mineral leaching',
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
                  'Conversely, extremely low TDS levels may indicate overly purified or distilled water, which lacks essential minerals and may not be suitable for long-term consumption.',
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
