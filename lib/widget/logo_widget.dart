import 'package:flutter/material.dart';

class LogoWidget extends StatelessWidget implements PreferredSizeWidget {
  const LogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      titleSpacing: -8,
      elevation: 0,
      leadingWidth: 0,
      centerTitle: false,
      automaticallyImplyLeading: false,
      title: Row(mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(
            'assets/images/carcirus_logo.png',
            height: 180,
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
