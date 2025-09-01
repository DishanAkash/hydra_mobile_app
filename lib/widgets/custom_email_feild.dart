import 'package:flutter/material.dart';
import 'package:hydra/constants.dart';

class CustomEmailField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final bool? validate;

  const CustomEmailField({
    super.key,
    required this.controller,
    required this.hintText,
    this.validate,
  });

  @override
  State<CustomEmailField> createState() => _CustomEmailFieldState();
}

class _CustomEmailFieldState extends State<CustomEmailField> {
  bool _isValidEmail = false;

  void _updateValidity(String email) {
    setState(() {
      _isValidEmail = validateEmail(email);
    });
  }

  bool validateEmail(String email) {
    return RegExp(
        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 13.0, vertical: 20),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: kGrey,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        // Define icon based on the validity of the email
        suffixIcon: _isValidEmail
            ? Icon(
          Icons.done,
          color: kLightBlue,
        )
            : Icon(
          Icons.mail_outlined,
          color: kGrey,
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: kGrey,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: kGrey,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: kGrey,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: kGrey,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: kGrey,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        hintText: widget.hintText,
        hintStyle: TextStyle(
          color: kGrey,
        ),
      ),
      cursorColor: kGrey,
      controller: widget.controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: TextInputType.emailAddress,
      onChanged: _updateValidity, // Update validity on text change
      validator: (value) {
        if (value!.isNotEmpty && !validateEmail(value)) {
          return 'Please enter a valid email';
        } else if (widget.validate != null && widget.validate == true && value.isEmpty) {
          return 'Please fill this field to continue';
        } else {
          return null;
        }
      },
    );
  }
}

