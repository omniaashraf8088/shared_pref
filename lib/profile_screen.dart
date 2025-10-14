import 'package:flutter/material.dart';
import 'package:shared_pref/widgets/star_rating.dart';
import 'package:shared_pref/generated/l10n.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.age, required this.statusType});

  final int age;
  final int statusType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).profile),
        backgroundColor: Colors.brown,
        elevation: 2,
      ),
      body: Stack(
        children: [
          // Background image
          Container(
            width: double.infinity,
            height: 200,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/woman_image.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Profile content
          Transform.translate(
            offset: const Offset(0, 150),
            child: Column(
              children: [
                // Profile avatar
                CircleAvatar(
                  radius: 50,
                  backgroundImage: const AssetImage(
                    'assets/images/woman_image.jpg',
                  ),
                ),
                const SizedBox(height: 16),

                // Name
                Text(
                  S.of(context).name.isNotEmpty ? 'Wafaa Ahmed' : 'Wafaa Ahmed',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                // Star rating
                const StarRating(value: 6),
                const SizedBox(height: 16),

                // Age and status
                Text(
                  '${S.of(context).age}: $age',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  '${S.of(context).status}: $statusType',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 32),

                // Action buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildActionButton(
                        icon: Icons.restaurant,
                        label: S.of(context).feed,
                        onPressed: () {
                          // Handle feed action
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${S.of(context).feed} action clicked!',
                              ),
                            ),
                          );
                        },
                      ),
                      _buildActionButton(
                        icon: Icons.favorite,
                        label: S.of(context).pet,
                        onPressed: () {
                          // Handle pet action
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${S.of(context).pet} action clicked!',
                              ),
                            ),
                          );
                        },
                      ),
                      _buildActionButton(
                        icon: Icons.directions_walk,
                        label: S.of(context).walk,
                        onPressed: () {
                          // Handle walk action
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${S.of(context).walk} action clicked!',
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return TextButton(
      onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.brown, size: 32),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.black87, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
