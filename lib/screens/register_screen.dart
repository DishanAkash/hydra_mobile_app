import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/screens/create_password_screen.dart';
import 'package:hydra/screens/email_verify_screen.dart';
import 'package:hydra/screens/loging_screen.dart';
import 'package:hydra/widgets/appbar.dart';
import 'package:hydra/widgets/custom_email_feild.dart';
import 'package:hydra/widgets/custom_submit_button.dart';
import 'package:hydra/widgets/custom_text_feild.dart';
import 'package:hydra/widgets/snack_bars.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController userNameController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController nicController = TextEditingController();
  bool _isChecked = false;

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
                  'Let’s get you registered',
                  style: GoogleFonts.inter(
                    color: kBlack,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Please create your account.',
                  style: GoogleFonts.inter(
                    color: kDarkGrey,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 60),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Enter Name',
                        style: GoogleFonts.inter(
                          color: kBlack,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      CustomTextField(
                        controller: userNameController,
                        hintText: 'John',
                        validate: true,
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Text(
                            'Email Address',
                            style: GoogleFonts.inter(
                              color: kBlack,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      CustomEmailField(
                        controller: emailController,
                        hintText: 'example@gmail.com',
                        validate: true,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Contact Number',
                        style: GoogleFonts.inter(
                          color: kBlack,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      CustomTextField(
                        controller: contactController,
                        hintText: '+94 77 777 7777',
                        validate: true,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'NIC Number',
                        style: GoogleFonts.inter(
                          color: kBlack,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      CustomTextField(
                        controller: nicController,
                        hintText: '111111111V',
                        validate: true,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Checkbox(
                            activeColor: kDarkBlue,
                            value: _isChecked,
                            onChanged: (bool? value) {
                              setState(() {
                                _isChecked = value ?? false;
                              });
                            },
                          ),
                          const Text("I agree to the Terms & Conditions"),
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: MediaQuery.of(context).size.height / 25,
                ),
                // const Spacer(),
                CustomSubmitButton(
                  title: 'Next',
                  color: kDarkBlue,
                  titleColor: kWhite,
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      if (_isChecked) {
                        // Navigate to the next screen
                        // Example:
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CreatePasswordScreen(
                              name: userNameController.text,
                              email: emailController.text,
                              contact: contactController.text,
                              nic: nicController.text,
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          errorSnackBar(
                              'Please accept the T&C to proceed'),
                        );
                      }
                    }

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
