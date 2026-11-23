import 'package:flutter/material.dart';
import 'package:proyecto/routes/routes.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _user = '';
  String _password = '';
  TextEditingController _inputFieldDateController = new TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Scaffold(
        appBar: AppBar(title: Text('Inputs de texto')),
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          children: [
            Image(
              image: AssetImage('assets/images/logo/blank.png'),
              width: 200,
              height: 200,
            ),
            Divider(),
            _crearUser(),
            Divider(),
            _crearPassword(),
            Divider(),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, 'users');
              },
              child: Text("Iniciar sesión"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _crearPassword() {
    return TextField(
      obscureText: true,
      decoration: InputDecoration(
        hintText: 'Contraseña',
        labelText: 'Contraseña',
        suffixIcon: Icon(Icons.lock_open),
        icon: Icon(Icons.lock),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
      onChanged: (valor) => setState(() {
        _password = valor;
      }),
    );
  }

  Widget _crearUser() {
    return TextField(
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        hintText: 'Usuario',
        labelText: 'Usuario',
        suffixIcon: Icon(Icons.alternate_email),
        icon: Icon(Icons.person),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
      onChanged: (valor) => setState(() {
        _user = valor;
      }),
    );
  }
}
