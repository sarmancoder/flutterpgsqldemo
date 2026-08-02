import 'package:flutter/material.dart';
import 'package:flutterpgsql/utils/ConnSQL.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatefulWidget {
  const LoginPage ({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acceder'),
      ),
      body: Center(
        child: SizedBox(
          width: 400,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              spacing: 10,
              children: [
                Text('Introduzca la contraseña', style: Theme.of(context).textTheme.headlineMedium),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Contraseña',
                          hintText: 'Contraseña',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock),
                        ),
                        onFieldSubmitted: (value) {
                          goToOrders(value);
                        },
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  child: const Text('Acceder'),
                  onPressed: () async {
                    goToOrders(passwordController.text);
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  goToOrders(String password) async {
    await DatabaseService.getInstance(password: password);
    context.push('/orders');
  }
}