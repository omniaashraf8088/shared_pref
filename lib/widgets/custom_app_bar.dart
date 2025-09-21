import 'package:flutter/material.dart';
import 'package:shared_pref/generated/l10n.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onThemeTap;
  final VoidCallback onLanguageTap;

  const CustomAppBar({
    super.key,
    required this.onThemeTap,
    required this.onLanguageTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              S.of(context).homeScreen,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: onThemeTap,
                icon: const Icon(Icons.palette_outlined),
                tooltip: S.of(context).changeTheme,
              ),
              IconButton(
                onPressed: onLanguageTap,
                icon: const Icon(Icons.language_outlined),
                tooltip: S.of(context).changeLanguage,
              ),
            ],
          ),
        ],
      ),
      backgroundColor: Colors.brown,
      elevation: 2,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
