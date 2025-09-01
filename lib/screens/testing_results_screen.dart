import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/widgets/appbar.dart';
import 'package:hydra/widgets/custom_submit_button.dart';

class TestingResultsScreen extends StatefulWidget {
  const TestingResultsScreen({super.key});

  @override
  State<TestingResultsScreen> createState() => _TestingResultsScreenState();
}

class _TestingResultsScreenState extends State<TestingResultsScreen> {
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
                Row(
                  children: [
                    Text(
                      'Testing Results',
                      style: GoogleFonts.inter(
                        color: Colors.black,
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'The results can be changing with the time since you are receiving data real-time.',
                  style: GoogleFonts.inter(
                    color: kBlack,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 135,
                  decoration: BoxDecoration(
                    color: kLightBlue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "pH Value",
                              style: GoogleFonts.inter(
                                color: kWhite,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        Center(
                          child: Text(
                            "7.96",
                            style: GoogleFonts.inter(
                              color: kWhite,
                              fontSize: 30,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Center(
                          child: Text(
                            "Status: Neutral",
                            style: GoogleFonts.inter(
                              color: kWhite,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 415),
                CustomSubmitButton(
                  title: 'Refresh',
                  color: kDarkBlue,
                  titleColor: kWhite,
                  onTap: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => const PasswordCompleteScreen(),
                    //   ),
                    // );
                    // if (_formKey.currentState!.validate()) {
                    //
                    //   // Perform submission logic here
                    // }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
