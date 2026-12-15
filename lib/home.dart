/*
[X] TODO: Añadir los elementos para desarrollar la interfaz sin estilos.
[X] TODO: Añadir estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[X] TODO: Estilo de los campos de entrada cambian cuando tienen el foco.
[X] TODO: Añadir para el primer campo de entrada la validación. Su valor debe tener entre
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir para el segundo campo de entrada la validación. Su valor debe tener entre
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir para el tercer campo de entrada la validación. La edad introducida
    debe estar comprendida entre 18 y 100 ambos inclusive.
    El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir funcionalidad al botón.
[X] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/material.dart';
// Importa la segunda pantalla (asegúrate de que la clase en terms_conditions.dart se llame TermsConditions)
import 'terms_conditions.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => HomeState();
}

class HomeState extends State<Home> {
  // Clave global para validar el formulario
  final _formKey = GlobalKey<FormState>();

  // Controladores para recoger el texto de cada campo
  final _contName = TextEditingController();
  final _contLastName = TextEditingController();
  final _contAge = TextEditingController();

  @override
  void dispose() {
    // Liberamos memoria al cerrar la vista
    _contName.dispose();
    _contLastName.dispose();
    _contAge.dispose();
    super.dispose();
  }

  /// Configura el estilo de los campos de texto y cambia su diseño al recibir el foco:
  /// - Sin foco: borde rectangular completo (OutlineInputBorder).
  /// - Con foco: solo línea inferior (UnderlineInputBorder).
  InputDecoration _estiloCampo(String texto) {
    return InputDecoration(
      labelText: texto,
      hintText: texto,
      labelStyle: const TextStyle(color: Colors.black87),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.black, width: 1.5),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.black, width: 2.0),
      ),
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 1.5),
      ),
      focusedErrorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 2.0),
      ),
    );
  }

  /// Valida el formulario y navega a la pantalla de Términos y Condiciones
  void _validarYNavegar() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TermsConditions(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Color de fondo gris claro indicado en la documentación
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          // SingleChildScrollView evita desbordamientos al abrir el teclado o mostrar errores
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 50.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logotipo superior con anchura exacta de 250 px
                Image.asset(
                  "assets/images/logo.png",
                  width: 250,
                ),

                // Bloque de formulario + botón con separación superior e inferior de 50 px
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Campo 1: First Name (entre 3 y 10 caracteres según el PDF)
                        TextFormField(
                          controller: _contName,
                          keyboardType: TextInputType.name,
                          decoration: _estiloCampo("First Name"),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Introduce tu nombre';
                            }
                            if (value.trim().length < 3 || value.trim().length > 10) {
                              return 'Debe tener entre 3 y 10 caracteres';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 10),

                        // Campo 2: Last Name (entre 3 y 10 caracteres según el PDF)
                        TextFormField(
                          controller: _contLastName,
                          keyboardType: TextInputType.name,
                          decoration: _estiloCampo("Last Name"),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Introduce tu apellido';
                            }
                            if (value.trim().length < 3 || value.trim().length > 10) {
                              return 'Debe tener entre 3 y 10 caracteres';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 10),

                        // Campo 3: Age (entre 18 y 100 inclusive)
                        TextFormField(
                          controller: _contAge,
                          keyboardType: TextInputType.number,
                          decoration: _estiloCampo("Age"),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Introduce tu edad';
                            }
                            final edad = int.tryParse(value.trim());
                            if (edad == null || edad < 18 || edad > 100) {
                              return 'Debe estar comprendida entre 18 y 100';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),

                        // Botón de inicio con color RGB(239, 56, 103)
                        ElevatedButton.icon(
                          onPressed: _validarYNavegar,
                          icon: const Icon(
                            Icons.gamepad,
                            color: Colors.blue,
                          ),
                          label: const Text(
                            "Go!!",
                            style: TextStyle(color: Colors.black),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromRGBO(239, 56, 103, 1),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18.0,
                              vertical: 10.0,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                        ),
                      ],
                    ),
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