import 'package:flutter/material.dart';
import 'package:kevin_p_2/screens/map_screen.dart';
import '../services/db_services.dart';
import '../screens/home_screen.dart';
import 'package:kevin_p_2/screens/profile_screen.dart';
import 'package:kevin_p_2/screens/wheater_screen.dart';
import 'package:kevin_p_2/screens/notice_screen.dart';


class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final Color primaryColor = const Color(0xFF0D47A1); // Azul oscuro
  final Color accentColor = Color(0xFFFF6F00); // Naranja

  // Lista de pantallas que se muestran según el índice
  final List<Widget> _screens = [
    // Pantalla principal: Clima
    Center(
      child: ElevatedButton(
        onPressed: () {},
        child: WeatherScreen(),
      ),
    ),
    //Noticias
    Center(
      child: ElevatedButton(
        onPressed: () {},
        child: MovableWeatherMap(),
      ),
    ),
    // Pantalla Mapa
    Center(
      child: ElevatedButton(
        onPressed: () {},
        child: NewsWidget(),
      ),
    ),

    // Pantalla Perfil
    Center(
      child: ElevatedButton(
        onPressed: () {},
        child: ProfileScreen(),
      ),
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ECOMAPA"),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: accentColor,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.wb_sunny),
            label: "Clima",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: "Mapa",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: "Noticias",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Perfil",
          ),
        ],
      ),
    );
  }
}
