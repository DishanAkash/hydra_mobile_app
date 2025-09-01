import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/dialogs/registration_complete_dialog.dart';
import 'package:hydra/services/firbase_servics.dart';
import 'package:hydra/widgets/custom_password_feild.dart';
import 'package:hydra/widgets/custom_submit_button.dart';
import 'package:hydra/widgets/snack_bars.dart';

class CreatePasswordScreen extends StatefulWidget {
  final String? name;
  final String? email;
  final String? contact;
  final String? nic;

  CreatePasswordScreen({
    super.key,
    this.name,
    this.email,
    this.contact,
    this.nic,
  });

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final FirebaseAuthService _authService = FirebaseAuthService();

  List<String> validationReasons = [
    "At least one uppercase letter",
    "At least one digit",
    "At least one special character",
    "Minimum length of 8 characters",
    "No spaces allowed"
  ];

  List<IconData> validationIcons = List.filled(5, Icons.check_circle_outline);
  List<bool> validationStatus = List.filled(5, false);

  void updatePassword(String value) {
    for (int i = 0; i < validationReasons.length; i++) {
      validationStatus[i] = validateCriterion(value, i);
      validationIcons[i] = validationStatus[i] ? Icons.check_circle : Icons.error_outline;
    }
    setState(() {});
  }

  bool validateCriterion(String value, int index) {
    switch (index) {
      case 0:
        return RegExp(r'[A-Z]').hasMatch(value);
      case 1:
        return RegExp(r'\d').hasMatch(value);
      case 2:
        return RegExp(r'[\W_]').hasMatch(value);
      case 3:
        return value.length >= 8;
      case 4:
        return !value.contains(' ');
      default:
        return false;
    }
  }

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.arrow_back,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      'Create Password',
                      style: GoogleFonts.inter(
                        color: Colors.black,
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Please create new password for your account.',
                  style: GoogleFonts.inter(
                    color: kBlack,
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
                      Row(
                        children: [
                          Text(
                            'New Password',
                            style: GoogleFonts.inter(
                              color: kDarkBlue,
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
                        onChange: (value) {
                          updatePassword(value);
                        },
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Text(
                            'Confirm Password',
                            style: GoogleFonts.inter(
                              color: kDarkBlue,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      CustomPasswordField(
                        controller: confirmPasswordController,
                        hintText: '**********',
                      ),
                      const SizedBox(height: 30),
                      Text(
                        'Password must be:',
                        style: GoogleFonts.notoSansBengali(
                          color: kGrey,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(
                        height: 300,
                        child: ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: validationReasons.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              leading: Icon(validationIcons[index]),
                              title: Text(
                                validationReasons[index],
                                style: TextStyle(
                                  color: validationStatus[index] ? kGreen : kDarkGrey,
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                CustomSubmitButton(
                  title: 'Create Password',
                  color: kDarkBlue,
                  titleColor: kWhite,
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      if (passwordController.text == confirmPasswordController.text) {
                        User? user = await _authService.signUpWithEmailAndPassword(
                          context,
                          widget.email!,
                          passwordController.text,
                        );

                        if (user != null) {
                          await _authService.saveUserData(
                            user,
                            widget.name!,
                            widget.email!,
                            widget.contact!,
                            widget.nic!,
                          );

                          showDialog(
                            context: context,
                            builder: (context) => const RegistrationCompleteDialog(),
                          );
                        }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          errorSnackBar('Passwords do not match.'),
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
