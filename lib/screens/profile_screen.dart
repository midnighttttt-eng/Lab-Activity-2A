import 'package:flutter/material.dart';
import 'package:dizon_mprog/constants.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget _stat(String value, String label) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: fbCardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: fbBorder),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: fbLightPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(color: fbTextMuted, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: fbLightPrimary),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(color: fbTextColorWhite, fontSize: 14),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [fbSecondary, fbPrimary, fbLightPrimary],
                  ),
                ),
              ),
              Positioned(
                bottom: -55,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: fbDarkPrimary,
                    shape: BoxShape.circle,
                  ),
                  child: const CircleAvatar(
                    radius: 56,
                    backgroundImage: AssetImage('assets/images/profile.jpg'),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 66),
          const Text(
            appName,
            style: TextStyle(
              color: fbTextColorWhite,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '@mrld',
            style: TextStyle(color: fbTextMuted, fontSize: 14),
          ),
          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'Sharing small moments, one post at a time.',
              textAlign: TextAlign.center,
              style: TextStyle(color: fbTextColorWhite, fontSize: 14),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                _stat('10', 'Posts'),
                _stat('20', 'Alerts'),
                _stat('6.5K', 'Likes'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: const Text('Edit profile'),
                style: FilledButton.styleFrom(
                  backgroundColor: fbLightPrimary,
                  foregroundColor: fbDarkPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: fbCardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: fbBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'About',
                  style: TextStyle(
                    color: fbTextColorWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                _infoRow(Icons.calendar_today_outlined, 'Joined December 2026'),
                _infoRow(Icons.phone_android, 'Built with Flutter'),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}