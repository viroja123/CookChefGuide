import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:package_info_plus/package_info_plus.dart';

class MenuTab extends StatelessWidget {
  const MenuTab({super.key});

  Future<void> _launchPrivacyPolicy() async {
    final Uri url = Uri.parse(
      'https://sites.google.com/view/cookchefguideprivacypolicy/home',
    );
    if (!await launchUrl(url)) {
      debugPrint('Could not launch $url');
    }
  }

  Future<void> _shareApp() async {
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();
    final String packageName = packageInfo.packageName;
    Share.share(
      'Check out the Cook Chef Guide app for amazing recipes: https://play.google.com/store/apps/details?id=$packageName',
    );
  }

  Future<void> _rateUs() async {
    try {
      final PackageInfo packageInfo = await PackageInfo.fromPlatform();
      final String packageName = packageInfo.packageName;
      final Uri url = Uri.parse(
        'https://play.google.com/store/apps/details?id=$packageName',
      );
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        debugPrint('Could not launch $url');
      }
    } catch (e) {
      debugPrint('Error launching review: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Settings'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.privacy_tip, color: Colors.orange),
            title: const Text('Privacy Policy'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: _launchPrivacyPolicy,
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.share, color: Colors.orange),
            title: const Text('Share App'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: _shareApp,
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.star, color: Colors.orange),
            title: const Text('Rate Us'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: _rateUs,
          ),
          const Divider(),
        ],
      ),
    );
  }
}
