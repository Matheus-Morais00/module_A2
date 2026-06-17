import 'package:flutter/material.dart';
import 'package:module_a2/pages/Dash.dart';
import 'package:module_a2/pages/Escolas.dart';

class Init extends StatefulWidget {
  const Init({super.key});

  @override
  State<Init> createState() => _InitState();
}

class _InitState extends State<Init> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(backgroundColor: Color(0XFF1999A1)),
        drawer: Drawer(
          backgroundColor: Color(0XFF1999A1),
          child: Column(
            children: [
              DrawerHeader(child: Image.asset('assets/aprender-plus-dark.png')),
              ListTile(
                title: Text('Home'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Init()),
                  );
                },
              ),
              ListTile(
                title: Text('Escolas'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Escolas()),
                  );
                },
              ),
              ListTile(
                title: Text('Logoat'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Dash()),
                  );
                },
              ),
            ],
          ),
        ),
        body: Center(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,

            child: Container(
              decoration: BoxDecoration(color: Color(0XFF1999A1)),
              child: Column(
                children: [
                  Text(
                    'Bem Vindo [nome de usuario]',
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
