import 'package:flutter/material.dart';
import 'package:shared_pref/generated/l10n.dart';
import 'package:shared_pref/widgets/action_card.dart';

class QuickActionsGrid extends StatelessWidget {
  final VoidCallback? onProfileTap;
  final VoidCallback? onSettingsTap;
  final VoidCallback? onFavoritesTap;
  final VoidCallback? onHistoryTap;

  const QuickActionsGrid({
    super.key,
    this.onProfileTap,
    this.onSettingsTap,
    this.onFavoritesTap,
    this.onHistoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).quickActions,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              ActionCard(
                icon: Icons.person,
                title: S.of(context).profile,
                subtitle: S.of(context).viewProfile,
                color: Colors.green,
                onTap: () {
                  print('Profile ActionCard onTap called');
                  if (onProfileTap != null) {
                    onProfileTap!();
                  }
                },
              ),
              ActionCard(
                icon: Icons.settings,
                title: S.of(context).settings,
                subtitle: S.of(context).appPreferences,
                color: Colors.orange,
                onTap: onSettingsTap,
              ),
              ActionCard(
                icon: Icons.favorite,
                title: S.of(context).favorites,
                subtitle: S.of(context).savedItems,
                color: Colors.red,
                onTap: onFavoritesTap,
              ),
              ActionCard(
                icon: Icons.history,
                title: S.of(context).history,
                subtitle: S.of(context).recentActivity,
                color: Colors.purple,
                onTap: onHistoryTap,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
