import 'package:flutter/material.dart';
import '../utils/constants.dart';

class CustomDrawer extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const CustomDrawer({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppConstants.tabColors[0],
                  AppConstants.tabColors[2],
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Marsa Dhiaulhaq Farras',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'mdhiaulhaq07@gmail.com',
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.dashboard,
            title: 'Dashboard',
            index: 0,
          ),
          _buildDrawerItem(
            context,
            icon: Icons.analytics,
            title: 'Analytics',
            index: 0, // Stay on home screen but show analytics tab
          ),
          _buildDrawerItem(
            context,
            icon: Icons.settings,
            title: 'Settings',
            index: 0, // Stay on home screen but show settings tab
          ),
          const Divider(),
          _buildDrawerItem(
            context,
            icon: Icons.search,
            title: 'Search',
            index: 1,
          ),
          _buildDrawerItem(
            context,
            icon: Icons.notifications,
            title: 'Notifications',
            index: 2,
          ),
          _buildDrawerItem(
            context,
            icon: Icons.person,
            title: 'Profile',
            index: 3,
          ),
          const Divider(),
          _buildDrawerItem(
            context,
            icon: Icons.help,
            title: 'Help & Support',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.info,
            title: 'About',
          ),
          _buildDrawerItem(
            context,
            icon: Icons.exit_to_app,
            title: 'Logout',
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    int? index,
  }) {
    return ListTile(
      leading: Icon(icon,
          color: index != null && index == 0
              ? AppConstants.tabColors[0]
              : Colors.grey[700]),
      title: Text(
        title,
        style: TextStyle(
          color: index != null && index == 0
              ? AppConstants.tabColors[0]
              : Colors.black87,
          fontWeight:
              index != null && index == 0 ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected:
          index != null && index == 0, // Only highlight if navigating to home
      selectedTileColor: AppConstants.tabColors[0].withOpacity(0.1),
      onTap: () {
        Navigator.pop(context); // Close drawer
        if (index != null) {
          if (index == 0) {
            // Navigate to home and set specific tab
            onItemSelected(0);
          } else {
            onItemSelected(index);
          }
        }
      },
    );
  }
}
