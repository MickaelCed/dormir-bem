import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/PagRegistros.dart';
import 'package:flutter_application_1/pages/PagSono.dart';
import 'package:flutter_application_1/widgets/OpenDrawer.dart';
import 'package:flutter_application_1/widgets/SettingsDrawer.dart';
import 'package:flutter_application_1/widgets/UserDrawer.dart';
import 'package:flutter_application_1/pages/PagZen.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const PagSono(),       // Pág principal
    const PagRegistros(),  // Pág de registros
    const PagZen(),         // Pág Canto Zen
  ];

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    resizeToAvoidBottomInset: false,
    appBar: AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.nights_stay, color: Colors.white, size: 26),
          SizedBox(width: 8),
          Text("DormirBem"),
        ],
      ),
    
      leading: const OpenDrawerIcon(),
      actions: const [
        OpenEndDrawerIcon(),
      ],
    
      backgroundColor: Color.fromARGB(255, 51, 45, 65),
      foregroundColor: Colors.white,
    ),  

    // Definir Drawers
    endDrawer: const UserDrawer(), 
    drawer: const SettingsDrawer(),


    backgroundColor: const Color.fromARGB(255, 62, 62, 91),
    body: _pages[_selectedIndex],
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) {
        setState(() => _selectedIndex = index);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.alarm), label: "Alarme"),
        BottomNavigationBarItem(icon: Icon(Icons.adjust), label: "Registros"),
        BottomNavigationBarItem(icon: Icon(Icons.audiotrack), label: "Canto Zen"),
      ],
    ),
    );
  }
}