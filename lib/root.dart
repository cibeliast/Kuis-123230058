import 'package:flutter/material.dart';
import 'package:kuis_123230058/screen/home_page.dart';
import 'package:kuis_123230058/screen/profile_page.dart';

class Root extends StatefulWidget {
  final String nama;

  const Root({super.key, required this.nama});
  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(username: widget.nama),
      ProfilePage(username: widget.nama),
    ];
    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
