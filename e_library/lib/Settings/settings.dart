import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          "Settings",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF1E3C72),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Account Section
          _buildSectionTitle("Account"),
          _buildSettingsTile(
            icon: Icons.person_outline,
            title: "Edit Profile",
            subtitle: "Update your personal details",
            onTap: () {},
          ),
          _buildSettingsTile(
            icon: Icons.lock_outline,
            title: "Change Password",
            subtitle: "Update your account security",
            onTap: () {},
          ),

          const SizedBox(height: 20),

          // App Preferences
          _buildSectionTitle("Preferences"),
          _buildSettingsTile(
            icon: Icons.notifications_outlined,
            title: "Notifications",
            subtitle: "Manage push notifications",
            onTap: () {},
          ),
          _buildSettingsTile(
            icon: Icons.language,
            title: "Language",
            subtitle: "Change app language",
            onTap: () {},
          ),
          _buildSettingsTile(
            icon: Icons.dark_mode_outlined,
            title: "Dark Mode",
            subtitle: "Enable or disable dark theme",
            trailing: Switch(
              value: false,
              onChanged: (val) {},
              activeColor: const Color(0xFF1E3C72),
            ),
          ),

          const SizedBox(height: 20),

          // About Section
          _buildSectionTitle("About"),
          _buildSettingsTile(
            icon: Icons.info_outline,
            title: "About App",
            subtitle: "Version 1.0.0",
            onTap: () {},
          ),
          _buildSettingsTile(
            icon: Icons.privacy_tip_outlined,
            title: "Privacy Policy",
            subtitle: "Read our data policies",
            onTap: () {},
          ),
          _buildSettingsTile(
            icon: Icons.article_outlined,
            title: "Terms & Conditions",
            subtitle: "Review app terms",
            onTap: () {},
          ),

          const SizedBox(height: 20),

          // Logout
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.logout, color: Colors.white),
            label: const Text("Logout"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }

  /// Section Title
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  /// Settings Tile
  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF1E3C72)),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: subtitle != null ? Text(subtitle) : null,
        trailing: trailing ?? const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
