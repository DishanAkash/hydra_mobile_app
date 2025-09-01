import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/screens/dashbord_screen.dart';
import 'package:hydra/screens/register_screen.dart';
import 'package:hydra/services/firbase_servics.dart';
import 'package:hydra/widgets/custom_email_feild.dart';
import 'package:hydra/widgets/custom_password_feild.dart';
import 'package:hydra/widgets/custom_submit_button.dart';
import 'package:hydra/widgets/snack_bars.dart';

class LoggingScreen extends StatefulWidget {
  const LoggingScreen({super.key});

  @override
  State<LoggingScreen> createState() => _LoggingScreenState();
}

class _LoggingScreenState extends State<LoggingScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FirebaseAuthService _authService = FirebaseAuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: kHorizontalPadding,
            vertical: kVerticalPadding,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    kLogoImageBlue,
                  ),
                  const SizedBox(height: 50),
                  Text(
                    'Let’s Sign you In',
                    style: GoogleFonts.inter(
                      color: kBlack,
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Please sign in to continue',
                    style: GoogleFonts.inter(
                      color: kDarkGrey,
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 60),
                  Column(
                    children: [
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
                      const SizedBox(height: 30),
                      Row(
                        children: [
                          Text(
                            'Enter Your Password',
                            style: GoogleFonts.inter(
                              color: kBlack,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      CustomPasswordField(
                        controller: passwordController,
                        hintText: '**********',
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) => const ForgotPassword(),
                          //   ),
                          // );
                        },
                        child: Text(
                          'Forgot Password?',
                          style: GoogleFonts.inter(
                            color: kBlack,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 170),
                  CustomSubmitButton(
                    title: 'Login',
                    titleColor: kWhite,
                    color: kDarkBlue,
                    onTap: () async {
                      if (_formKey.currentState!.validate()) {
                        User? user = await _authService.signInWithEmailAndPassword(
                          context,
                          emailController.text,
                          passwordController.text,
                        );

                        if (user != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            successSnackBar('Logging SuccessFully'),
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DashBordScreen(),
                            ),
                          );
                        }
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Need an Account?',
                        style: GoogleFonts.notoSansBengali(
                          color: kDarkGrey,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 5),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'Register',
                          style: GoogleFonts.notoSansBengali(
                            color: kBlack,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
