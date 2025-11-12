import 'package:flutter/material.dart';

class Pantallaformulario extends StatefulWidget {
  const Pantallaformulario({super.key});

  @override
  State<Pantallaformulario> createState() => _PantallaformularioState();
}

class _PantallaformularioState extends State<Pantallaformulario> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String _terminos = 'No aceptar terminos';

  // Expresión regular para el email
  final RegExp emailRegex =
      RegExp(r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');

  // Expresión para verificar contraseña segura (8+ y un símbolo)
  final RegExp passwordRegex = RegExp(r'^(?=.*[!@#\$%^&*(),.?":{}|<>/\\~_\-]).{8,}$');

  void _borrarCampos() {
    _emailController.clear();
    _loginController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
    setState(() {
      _terminos = 'No aceptar terminos';
    });
  }

  void _enviarFormulario() {
    if (_formKey.currentState!.validate()) {
      if (_terminos == 'Aceptar terminos') {
        Navigator.pushNamed(
          context,
          '/resultado',
          arguments: {
            'email': _emailController.text,
            'login': _loginController.text,
          },
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Debes aceptar los terminos')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Formulario de registro')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // EMAIL
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(labelText: 'Correo electronico'),
                  validator: (valor) {
                    if (valor == null || valor.isEmpty) {
                      return 'Introduce correo';
                    } else if (!emailRegex.hasMatch(valor)) {
                      return 'Correo invalido';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),

                // LOGIN
                TextFormField(
                  controller: _loginController,
                  decoration: InputDecoration(labelText: 'Nombre de usuario'),
                  validator: (valor) {
                    if (valor == null || valor.isEmpty) {
                      return 'Introduce un nombre de usuario';
                    } else if (valor.toLowerCase() == 'admin') {
                      return 'El usuario "admin" no está permitido';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),

                // CONTRASEÑA
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(labelText: 'Contraseña'),
                  validator: (valor) {
                    if (valor == null || valor.isEmpty) {
                      return 'Introduce una contraseña';
                    } else if (!passwordRegex.hasMatch(valor)) {
                      return 'Debe tener al menos 8 caracteres y un simbolo';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),

                // CONFIRMAR CONTRASEÑA
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: true,
                  decoration: InputDecoration(labelText: 'Confirmar contraseña'),
                  validator: (valor) {
                    if (valor != _passwordController.text) {
                      return 'Las contraseñas no coinciden';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // DROPDOWN CORREGIDO
                DropdownButtonFormField<String>(
                  value: _terminos,
                  items: const [
                    DropdownMenuItem(
                      value: 'Aceptar terminos',
                      child: Text('Aceptar terminos'),
                    ),
                    DropdownMenuItem(
                      value: 'No aceptar terminos', 
                      child: Text('No aceptar terminos'),
                    ),
                  ],
                  onChanged: (valor) {
                    setState(() {
                      _terminos = valor!;
                    });
                  },
                  decoration: InputDecoration(labelText: 'Terminos'),
                ),
                SizedBox(height: 30),

                // BOTONES
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                        onPressed: _enviarFormulario, child: Text('Enviar')),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent),
                      onPressed: _borrarCampos,
                      child: Text('Borrar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
