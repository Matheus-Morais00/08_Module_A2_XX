import 'package:flutter/material.dart';
import 'package:module12/pages/escolas.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart';

class Detalhe extends StatefulWidget {
  final Map escola;
  const Detalhe({super.key, required this.escola});

  @override
  State<Detalhe> createState() => _DetalheState();
}

class _DetalheState extends State<Detalhe> {
  List comentarios = [];

  @override
  void initState() {
    super.initState();
    listcomentarios();
  }

  Future<void> listcomentarios() async {
    final response = await http.get(Uri.parse(''));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XFF00879E),
        title: Text(
          'Detalhes da EsRcola',
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20),
            Text(
              '${widget.escola['nome']}',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Image.memory(base64Decode(widget.escola['image'].split(',').last)),
          ],
        ),
      ),
    );
  }
}
