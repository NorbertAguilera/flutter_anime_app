import 'package:flutter/material.dart';
import 'package:flutter_application_1/Pagines/plincipal.dart';
import 'package:flutter_application_1/Pagines/preferits.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MyHomePage(title: 'Home'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int index = 0;
  static final List<Widget> _widgetOptions = <Widget>[
    Principal(),
    Preferits()
  ];

  void _onItemTapped(int indexS) {
    setState(() {
      index = indexS;
    });
  }

  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center( child: _widgetOptions.elementAt(index),),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inici',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.beenhere),
            label: 'Preferits',
          ),
        ],
        currentIndex: index, // L'ítem que està actiu
        selectedItemColor: Colors.amber[800], // Color de l'ítem seleccionat
        onTap: _onItemTapped, // Callback quan es toca un ítem      
      )
    );
  }
}
