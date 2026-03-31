import 'package:flutter/material.dart';
import '../tabs/home_tab.dart';
import '../tabs/claims_tab.dart';
import '../tabs/calculator_tab.dart';
import '../tabs/my_policy_tab.dart';
import '../profile/profile_page.dart';

class WorkerMainNav extends StatefulWidget {
  const WorkerMainNav({super.key});

  @override
  State<WorkerMainNav> createState() => _WorkerMainNavState();
}

class _WorkerMainNavState extends State<WorkerMainNav> {
  int _currentIndex = 0;

  final List<Widget> _tabs = const [
    HomeTab(),
    ClaimsTab(),
    CalculatorTab(),
    MyPolicyTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final primaryBlue = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('GigShield', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const CircleAvatar(
               backgroundColor: Color(0xFFE2E8F0),
               child: Icon(Icons.person, color: Color(0xFF64748B)),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _tabs,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: primaryBlue,
        unselectedItemColor: Colors.grey[400],
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Claims'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate_outlined), label: 'Calculator'),
          BottomNavigationBarItem(icon: Icon(Icons.shield), label: 'My Policy'),
        ],
      ),
    );
  }
}
