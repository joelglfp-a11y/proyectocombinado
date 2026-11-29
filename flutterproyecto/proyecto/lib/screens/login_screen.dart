import 'package:flutter/material.dart';
import 'package:proyecto/services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _cargando = false;

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _iniciarSesion() async {
    final usuario = _userController.text.trim();
    final contrasenya = _passwordController.text;

    if (usuario.isEmpty || contrasenya.isEmpty) {
      _mostrarError('Rellena usuario y contraseña');
      return;
    }

    setState(() => _cargando = true);
    try {
      await AuthService.login(usuario, contrasenya);
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, 'users');
    } on AuthException catch (e) {
      _mostrarError(e.mensaje);
    } catch (_) {
      _mostrarError('Ha ocurrido un error inesperado');
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  void _mostrarError(String mensaje) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(mensaje)));
  }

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
              onPressed: _cargando ? null : _iniciarSesion,
              child: _cargando
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text("Iniciar sesión"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _crearPassword() {
    return TextField(
      controller: _passwordController,
      obscureText: true,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _iniciarSesion(),
      decoration: InputDecoration(
        hintText: 'Contraseña',
        labelText: 'Contraseña',
        suffixIcon: Icon(Icons.lock_open),
        icon: Icon(Icons.lock),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  Widget _crearUser() {
    return TextField(
      controller: _userController,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.next,
      autocorrect: false,
      decoration: InputDecoration(
        hintText: 'Usuario',
        labelText: 'Usuario',
        suffixIcon: Icon(Icons.alternate_email),
        icon: Icon(Icons.person),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
