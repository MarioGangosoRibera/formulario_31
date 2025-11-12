import 'package:flutter/material.dart';

class Pantallaresultado extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Map datos =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(title: Text('Datos Enviados')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('📧 Correo: ${datos['email']}',
                style: TextStyle(fontSize: 18)),
            Text('👤 Usuario: ${datos['login']}',
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Volver'),
            ),
          ],
        ),
      ),
    );
  }
}
