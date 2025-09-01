import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hydra/constants.dart';
import 'package:hydra/dialogs/confirm_logout_dialog.dart';
import 'package:hydra/widgets/custom_submit_button_with_icon.dart';
import 'package:hydra/widgets/select_image_bottom_sheet.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  TextEditingController imagePathController = TextEditingController();
  bool imageChanged = false;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body:  Padding(
        padding: EdgeInsets.symmetric(
          horizontal: kHorizontalPadding,
          vertical: kVerticalPadding,
        ),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  imageChanged
                      ? imagePathController.text.isEmpty
                      ? CircleAvatar(
                    radius: 90,
                    backgroundColor: Colors.transparent,
                    backgroundImage: AssetImage(
                      kProfileHolder,
                    ),
                  )
                      : CircleAvatar(
                    radius: 90,
                    backgroundColor: Colors.transparent,
                    backgroundImage: FileImage(
                      File(
                        imagePathController.text,
                      ),
                    ),
                  )
                      : imagePathController.text.isEmpty
                      ? CircleAvatar(
                    radius: 90,
                    backgroundColor: Colors.transparent,
                    backgroundImage: AssetImage(
                      kProfileHolder,
                    ),
                  )
                      : CircleAvatar(
                    radius: 90,
                    backgroundColor: Colors.transparent,
                    backgroundImage: AssetImage(
                      kProfileHolder,
                    ),
                  ),
                  imagePathController.text.isEmpty
                      ? Positioned(

                    bottom: 5,
                    right: 5,
                    child: GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) {
                            return SelectImageBottomSheet(
                              imagePathController: imagePathController,
                            );
                          },
                        ).whenComplete(() {
                          setState(() {
                            imageChanged = true;
                          });
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(1),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: kDarkBlue,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Icon(
                            Icons.camera_alt_outlined,
                            color: kWhite,
                          ),
                        ),
                      ),
                    ),
                  )
                      : const SizedBox(),
                  imagePathController.text.isNotEmpty
                      ? Positioned(
                    bottom: 5,
                    right: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            imageChanged = true;
                            imagePathController.clear();
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: kDarkBlue,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Icon(
                              Icons.delete_forever,
                              color: kWhite,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                      : const SizedBox(),
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            CustomOutlineSubmitButtonWithIcon(
              title: 'Change Password',
              color: kBlack,
              onTap: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => const ChangePasswordScreen(),
                //   ),
                // );
              },
              icon: Image.asset(
                kChangePasswordIcon,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            CustomOutlineSubmitButtonWithIcon(
              title: 'Logout',
              color: kBlack,
              showArrowIcon: false,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => const ConfirmLogoutDialog(),
                );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => const ChangePasswordScreen(),
                //   ),
                // );
              },
              icon: Image.asset(
                kLogOutIcon,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
