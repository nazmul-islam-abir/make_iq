import 'package:flutter/material.dart';
import 'package:flutter_iq/Screens/leaderboard.dart';
import 'package:flutter_iq/Screens/list.dart';
import 'package:flutter_iq/Screens/profile.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkMode = false;
  bool notificationsEnabled = true;
  bool soundEffectsEnabled = true;
  int _selectedIndex = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.menu,
                    color: Color.fromARGB(255, 0, 0, 0),
                    size: 28,
                  ),
                ),
                const Text(
                  'Flutter IQ',
                  style: TextStyle(
                    color: Color.fromARGB(255, 0, 0, 0),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/icon.png',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _buildSectionHeader("Appearance"),
            SwitchListTile(
              secondary: const Icon(Icons.dark_mode),
              title: const Text("Dark Mode"),
              subtitle: const Text("Enable dark theme for the app"),
              value: isDarkMode,
              onChanged: (bool value) {
                setState(() {
                  isDarkMode = value;
                });
              },
            ),
            const Divider(),
            _buildSectionHeader("Notifications"),
            SwitchListTile(
              secondary: const Icon(Icons.notifications),
              title: const Text("Push Notifications"),
              subtitle: const Text("Receive quiz reminders and updates"),
              value: notificationsEnabled,
              onChanged: (bool value) {
                setState(() {
                  notificationsEnabled = value;
                });
              },
            ),
            const Divider(),
            _buildSectionHeader("General"),
            SwitchListTile(
              secondary: const Icon(Icons.volume_up),
              title: const Text("Sound Effects"),
              subtitle: const Text("Play sounds during quiz"),
              value: soundEffectsEnabled,
              onChanged: (bool value) {
                setState(() {
                  soundEffectsEnabled = value;
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text("Language"),
              trailing: const Text("English"),
              onTap: () {
                // Handle language change
              },
            ),
            const Divider(),
            _buildSectionHeader("Support"),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text("About Flutter IQ"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text("Privacy Policy"),
              onTap: () {
                // Navigate to privacy policy
              },
            ),
            ListTile(
              leading: const Icon(Icons.help_outline),
              title: const Text("Help & Feedback"),
              onTap: () {
                // Navigate to help
              },
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text(
                  "Version 1.0.0",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 225, 225, 225),
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == _selectedIndex) return;
          setState(() {
            _selectedIndex = index;
          });

          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ListScreen()),
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LeaderboardPage()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
          }
        },
        selectedItemColor: const Color.fromARGB(255, 200, 206, 255),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: 'Leaderboard',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple.shade700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
