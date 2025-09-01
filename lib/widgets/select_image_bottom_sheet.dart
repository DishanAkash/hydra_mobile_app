import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hydra/constants.dart';
import 'package:image_picker/image_picker.dart';

class SelectImageBottomSheet extends StatelessWidget {
  final TextEditingController imagePathController;
  const SelectImageBottomSheet({
    super.key,
    required this.imagePathController,
  });

  Future<void> _openGallery(BuildContext context) async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      imagePathController.text = pickedFile.path;
      Navigator.pop(context);
    }
  }

  Future<void> _openCamera(BuildContext context) async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      imagePathController.text = pickedFile.path;
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        decoration: BoxDecoration(
          color: kGrey,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ListTile(
              leading: Icon(
                Icons.camera_alt_outlined,
                color: kDarkBlue,
              ),
              title: Text(
                'Take photo',
                style: GoogleFonts.inter(
                  color: kDarkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                _openCamera(context);
              },
            ),
            ListTile(
              leading: Icon(
                Icons.image_outlined,
                color: kDarkBlue,
              ),
              title: Text(
                'Choose from gallery',
                style: GoogleFonts.inter(
                  color: kDarkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                _openGallery(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}