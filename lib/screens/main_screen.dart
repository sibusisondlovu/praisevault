import 'package:flutter/material.dart';
import 'music_screen.dart';
import 'revival_screen.dart';
import 'branch_locator_screen.dart';
import 'profile_screen.dart';
import '../widgets/dialogs/upgrade_dialog.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  bool _isPro = false;
  // User? _currentUser; // Unused in original code

  void _showUpgradeDialog() {
    showDialog(
      context: context,
      builder: (context) => UpgradeDialog(
        onUpgrade: () {
          setState(() => _isPro = true);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Recreating screens in build to ensure state (isPro) propagates correctly.
    // Note: State (like audio position) will be lost on tab switch, matching original behavior.
    final List<Widget> _screens = [
      MusicScreen(isPro: _isPro, onUpgradeTap: _showUpgradeDialog),
      RevivalScreen(isPro: _isPro),
      BranchLocatorScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.music_note, color: Colors.purple),
            SizedBox(width: 8),
            Text('PraiseVault'),
          ],
        ),
        actions: [
          if (_isPro)
            Padding(
              padding: EdgeInsets.only(right: 8),
              child: Chip(
                label: Text('PRO', style: TextStyle(fontWeight: FontWeight.bold)),
                backgroundColor: Colors.amber,
                labelStyle: TextStyle(color: Colors.black),
              ),
            ),
          IconButton(
            icon: Icon(Icons.account_circle),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileScreen(isPro: _isPro)),
              );
            },
          ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Color(0xFF16213e),
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.library_music),
            label: 'Music',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event),
            label: 'Revivals',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: 'Branches',
          ),
        ],
      ),
    );
  }
}
