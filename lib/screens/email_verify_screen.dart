import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/screens/create_password_screen.dart';
import 'package:hydra/widgets/appbar.dart';
import 'package:hydra/widgets/custom_submit_button.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';

class EmailVerifyScreen extends StatefulWidget {
  const EmailVerifyScreen({super.key});

  @override
  State<EmailVerifyScreen> createState() => _EmailVerifyScreenState();
}

class _EmailVerifyScreenState extends State<EmailVerifyScreen> {
  String otpCode = '';
  late Timer _timer;
  int _duration = 60;

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (_duration == 0) {
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            _duration--;
          });
        }
      },
    );
  }

  void resetTimer() {
    setState(() {
      _duration = 60;
    });
    startTimer();
  }

  @override
  void initState() {
    startTimer();
    super.initState();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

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
                    'Verify your email',
                    style: GoogleFonts.inter(
                      color: kBlack,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'We have sent you an OTP to your email address',
                    style: GoogleFonts.inter(
                      color: kDarkGrey,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    'please enter the OTP to verify your email.',
                    style: GoogleFonts.inter(
                      color: kDarkGrey,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  OTPTextField(
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    keyboardType: TextInputType.number,
                    length: 4,
                    width: double.maxFinite,
                    fieldWidth: 60,
                    fieldStyle: FieldStyle.box,
                    otpFieldStyle: OtpFieldStyle(
                      backgroundColor: kGrey,
                      borderColor: Colors.transparent,
                      disabledBorderColor: Colors.transparent,
                      enabledBorderColor: Colors.transparent,
                      errorBorderColor: Colors.transparent,
                      focusBorderColor: Colors.transparent,
                    ),
                    style: GoogleFonts.urbanist(
                      color: kGrey,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                    textFieldAlignment: MainAxisAlignment.spaceAround,
                    onChanged: (pin) {},
                    onCompleted: (pin) {
                      otpCode = pin;
                    },
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  _duration != 0
                      ? Center(
                          child: GestureDetector(
                            onTap: () {
                              if (_duration == 0) {
                                resetTimer();
                              }
                            },
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Resend OTP in ',
                                    style: GoogleFonts.inter(
                                      color: kBlack,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.20,
                                    ),
                                  ),
                                  TextSpan(
                                    text: _duration.toString(),
                                    style: GoogleFonts.inter(
                                      color: kPrimaryColor,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.20,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' s',
                                    style: GoogleFonts.inter(
                                      color: kBlack,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.20,
                                    ),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : Center(
                          child: GestureDetector(
                            onTap: () {
                              resetTimer();
                              // Provider.of<AuthenticationService>(context, listen: false).sendOtp(
                              //     context, widget.newEmail.toString(), widget.password.toString());
                            },
                            child: Text(
                              'Resend OTP',
                              style: GoogleFonts.inter(
                                color: kLightBlue,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.20,
                              ),
                            ),
                          ),
                        ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 2.1,
                  ),
                  CustomSubmitButton(
                    title: 'Verify',
                    color: kDarkBlue,
                    titleColor: kWhite,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreatePasswordScreen(),
                        ),
                      );

                      //   if (_formKey.currentState!.validate()) {
                      //     AuthenticationService().login(
                      //       context,
                      //       mobileCountryController.text,
                      //       emailController.text,
                      //       passwordController.text,
                      //     );
                      //   }
                    },
                  ),
                ],
              ),
            )),
      ),
    );
  }
}
