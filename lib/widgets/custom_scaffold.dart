import 'package:flutter/material.dart';
import 'package:maringa_turista/core/constants/app_colors.dart';
import 'package:maringa_turista/features/eventos/eventos_list_page.dart';
import 'package:maringa_turista/features/ponto_turistico/pontos_turisticos_list_page.dart';

class CustomScaffold extends StatefulWidget {
  const CustomScaffold({super.key});

  @override
  State<CustomScaffold> createState() => _CustomScaffoldState();
}

class _CustomScaffoldState extends State<CustomScaffold> {
  int _selectedIndex = 0; // O índice do item selecionado na BottomNavigationBar

  // Lista de widgets (telas) que serão exibidos no corpo do Scaffold
  final List<Widget> _widgetOptions = <Widget>[
    const PontosTuristicosListPage(),
    const EventosListPage(),
    const Text(
      'Tela de Perfil',
      style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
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
      appBar: AppBar(title: const Text('Maringá Turista')),
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Lugares'),
          BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Eventos'),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: 'Noticias',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.terciaria,
        onTap: _onItemTapped,
      ),
    );
  }
}
