import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:module12/pages/dash.dart';
import 'package:http/http.dart' as http;
import 'package:module12/pages/detalhe.dart';

class Escolas extends StatefulWidget {
  const Escolas({super.key});

  @override
  State<Escolas> createState() => _EscolasState();
}

class _EscolasState extends State<Escolas> {
  List escolasList = [];
  @override
  void initState() {
    super.initState();
    escolas();
  }

  Future<void> escolas() async {
    final Response = await http.get(
      Uri.parse('http://10.0.2.2:4000/api/escolas'),
    );

    if (Response.statusCode == 200) {
      final data = jsonDecode(Response.body);

      setState(() {
        escolasList = data;
      });
    } else {
      print('nao consigo puxar');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XFF00879E),
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Dash(name: '')),
            );
          },
          icon: Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: Text(
          'Lista de Escolas',
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
      ),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Container(
          decoration: BoxDecoration(color: Color(0XFF00879E)),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 30),
                Expanded(
                  child: ListView.builder(
                    itemCount: escolasList.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: SizedBox(
                          width: double.infinity,
                          height: 70,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                      ),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => Detalhe(
                                              escola: escolasList[index],
                                            ),
                                          ),
                                        );
                                      },
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                escolasList[index]['nome'],
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              SizedBox(width: 5),
                                              ...List.generate(5, (index) {
                                                return Icon(
                                                  Icons.star,
                                                  color: Colors.yellow,
                                                  size: 10,
                                                );
                                              }),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
