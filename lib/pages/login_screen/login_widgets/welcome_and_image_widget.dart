import 'package:flutter/material.dart';

class WelcomeAndImageWidget extends StatelessWidget {
  const WelcomeAndImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [Image.asset(
                    "assets/images/to_do_list_icon_login_screen.png",
                    height: 150,
                  ),
                  const SizedBox(height: 16),
                  Text("Welcome !",
                      style:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16)],
    );
  }
}
