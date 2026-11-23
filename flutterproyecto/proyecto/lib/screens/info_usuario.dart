import 'package:flutter/material.dart';

class InfoUsuario extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Información del Usuario')),
      body: Column(
        children: [
          Center(
            child: Container(
              padding: EdgeInsets.all(6.5),
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/usuario.jpg'),
                radius: 65,
              ),
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Nombre de usuario', style: TextStyle(fontSize: 18)),
            ],
          ),
          SizedBox(height: 50),

          Padding(
            padding: EdgeInsets.all(20),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                Icon(Icons.email, color: Colors.blue, size: 15),
                Text(
                  'Correo electrónico: ',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 5),
                Text('@gmail.com', style: TextStyle(fontSize: 18)),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                Icon(Icons.phone, color: Colors.blue, size: 15),
                Text(
                  'Telefono: ',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 5),
                Text('123-456-7890', style: TextStyle(fontSize: 18)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
