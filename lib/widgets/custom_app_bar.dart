import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double horizontalPadding;

  const CustomAppBar({super.key, required this.horizontalPadding});

  final dividerIndent = 10.0;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actionsPadding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      title: Text(
        "Maleva Reads",
        style: TextStyle(color: Theme.of(context).colorScheme.primary),
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.0),
        child: Divider(
          color: Theme.of(context).dividerColor,
          indent: dividerIndent,
          endIndent: dividerIndent,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
