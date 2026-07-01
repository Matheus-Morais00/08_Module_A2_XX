import 'package:flutter/material.dart';
import 'package:module12/pages/escolas.dart';
import 'Map.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Dash extends StatefulWidget {
  final String name;
  const Dash({super.key, required this.name});

  @override
  State<Dash> createState() => _DashState();
}

class _DashState extends State<Dash> {
  String motd = "carregando...";

  @override
  void initState() {
    super.initState();
    motd1();
  }

  Future<void> motd1() async {
    final response = await http.get(
      Uri.parse('http://10.0.2.2:4000/api/motds'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      setState(() {
        motd = data['MOTD'];
      });
    } else {
      print('errado');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Bem-Vindo ${widget.name}',
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
        backgroundColor: Color(0XFF00879E),
      ),
      drawer: Drawer(
        backgroundColor: Color(0XFF00879E),
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/aprender-plus-icon.png',
                        width: 90,
                        height: 90,
                      ),
                      SizedBox(width: 10),
                      Text('Aprender+'),
                    ],
                  ),
                ],
              ),
            ),
            ListTile(
              title: Text('Lista das Escolas'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Escolas()),
                );
              },
            ),
            ListTile(
              title: Text('Mapa'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Map()),
                );
              },
            ),
            ListTile(
              title: Text('Logoat'),
              onTap: () {
                SystemNavigator.pop();
              },
            ),
          ],
        ),
      ),

      body: SizedBox(
        width: double.infinity,
        height: double.infinity,

        child: Container(
          decoration: BoxDecoration(color: Color(0XFF00879E)),

          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 50),

                  Text(
                    motd,
                    style: TextStyle(fontSize: 20, color: Colors.white),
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
