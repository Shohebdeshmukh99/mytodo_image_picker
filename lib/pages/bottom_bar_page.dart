import 'package:flutter/material.dart';
import 'package:todo_wiht_image_picker/pages/profile_image_page.dart';
import 'package:todo_wiht_image_picker/pages/todo_page.dart';


class BottomNagivationBar extends StatefulWidget {
  const BottomNagivationBar({super.key});

  @override
  State<BottomNagivationBar> createState() => _BottomNagivationBarState();
}

class _BottomNagivationBarState extends State<BottomNagivationBar> {
  int _currentIndex = 0;

  final pages = [
    const TodoPage(),
    const ProfileImagePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.check_box), label: 'To-Do'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
