import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "Settings & Support",
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSectionHeader("ACCOUNT"),
            buildSection([
              SettingsTile(
                icon: LucideIcons.user,
                title: 'Personal Detail',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.package,
                title: 'Order History',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.mapPin,
                title: 'Saved Addresses',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.lock,
                title: 'Change Password',
                onTap: () {},
              ),
            ]),

            const SizedBox(height: 20),

            buildSectionHeader("SHOPPING"),
            buildSection([
              SettingsTile(
                icon: LucideIcons.heart,
                title: 'Wishlist',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.refreshCw,
                title: 'Buy Again / Reorder',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.ticket,
                title: 'Coupons & Vouchers',
                onTap: () {},
              ),
            ]),

            const SizedBox(height: 20),

            buildSectionHeader("APP SETTINGS"),
            buildSection([
              SettingsTile(
                icon: LucideIcons.moon,
                title: 'Dark / Light Mode',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.globe,
                title: 'Language',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.bell,
                title: 'Notification Preferences',
                onTap: () {},
              ),
            ]),

            const SizedBox(height: 20),

            buildSectionHeader("SUPPORT"),
            buildSection([
              SettingsTile(
                icon: LucideIcons.helpCircle,
                title: 'Help Center / FAQ',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.messageCircle,
                title: 'Contact Us',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.alertTriangle,
                title: 'Report a Problem',
                onTap: () {},
              ),
            ]),

            const SizedBox(height: 20),

            buildSectionHeader("LEGAL & SECURITY"),
            buildSection([
              SettingsTile(
                icon: LucideIcons.shield,
                title: 'Privacy Policy',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.fileText,
                title: 'Terms of Service',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.key,
                title: 'Two-Factor Authentication (2FA)',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.monitor,
                title: 'Active Sessions',
                onTap: () {},
              ),
              divider(),
              SettingsTile(
                icon: LucideIcons.trash2,
                title: 'Delete Account',
                onTap: () {},
              ),
            ]),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // 📌 Section Container
  Widget buildSection(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(children: children),
    );
  }

  Widget buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget divider() {
    return Divider(height: 1, color: Colors.grey.shade300);
  }
}

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
  Widget buildSection(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(children: children),
    );
  }

 Widget divider() {
    return Divider(height: 1, color: Colors.grey.shade300);
  }