import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:module12/pages/dash.dart';
import 'dart:convert';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool obscure = true;

  Future<void> getLogin() async {
    var url = Uri.parse('http://10.0.2.2:4000/api/login');

    try {
      var response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );
      if (response.statusCode == 200) {
        String token = jsonDecode(response.body)['token'];
        var resposta = await http.get(
          Uri.parse('http://10.0.2.2:4000/api/users'),
          headers: {
            'Authorization': 'Bearer $token',
            'Accept': 'application/json',
          },
        );

        if (resposta.statusCode == 200) {
          List usuarios = jsonDecode(resposta.body);

          var usuario = usuarios.firstWhere(
            (u) => u['email'] == emailController.text,
            orElse: () => null,
          );

          if (usuario != null) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Dash(name: usuario['name']),
              ),
            );
          } else {
            print('Usuário não encontrado na lista');
          }
        } else {
          print('Erro ao carregar usuários: ${resposta.statusCode}');
        }
      } else {
        print('Login Errado confira');
      }
    } catch (e) {
      print(e);
    }
  }

  void _trocarSenha() {
    setState(() {
      obscure = !obscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  label: Text('Email'),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 10),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                  label: const Text('Senha'),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: _trocarSenha,
                    icon: Icon(
                      obscure ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
                obscureText: obscure,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  getLogin();
                },
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
