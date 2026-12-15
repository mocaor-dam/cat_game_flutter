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
[] TODO: Añadir funcionalidad al botón.
[] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => HomeState();
}

class HomeState extends State<Home> {
  final _formKey = GlobalKey<FormState>();
  var _contName = TextEditingController();
  var _contLastName = TextEditingController();
  var _contAge = TextEditingController();

  @override
  void dispose() {
    _contName.dispose();
    _contLastName.dispose();
    _contAge.dispose();
    super.dispose();
  }

  // Metodo auxiliar para dar estilo a los campos y cambiar el borde según el foco
  InputDecoration _estiloCampo(String texto) {
    return InputDecoration(
      labelText: texto,
      hintText: texto,
      labelStyle: const TextStyle(color: Colors.black87),
      // Estilo cuando NO tiene el foco: recuadro completo
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.black, width: 1.5),
      ),
      // Estilo cuando SÍ tiene el foco: solo línea inferior
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.black, width: 2.0),
      ),
      // Estilos cuando salte un error de validación
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 1.5),
      ),
      focusedErrorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 2.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Padding(

          padding: const EdgeInsets.symmetric(horizontal: 50.0),
          child: Column(
            children: [
              Expanded(child: Image.asset("assets/images/logo.png")),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Campo 1: First Name (entre 3 y 8 caracteres, teclado de nombre)
                      TextFormField(
                        controller: _contName,
                        keyboardType: TextInputType.name,
                        decoration: _estiloCampo("First Name"),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Introduce tu nombre';
                          }
                          if (value.trim().length < 3 || value.trim().length > 8) {
                            return 'Debe tener entre 3 y 8 caracteres';
                          }
                          return null; // Válido
                        },
                      ),
                      const SizedBox(height: 10),
                      // Campo 2: Last Name (entre 3 y 8 caracteres, teclado de nombre)
                      TextFormField(
                        controller: _contLastName,
                        keyboardType: TextInputType.name,
                        decoration: _estiloCampo("Last Name"),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Introduce tu apellido';
                          }
                          if (value.trim().length < 3 || value.trim().length > 8) {
                            return 'Debe tener entre 3 y 8 caracteres';
                          }
                          return null; // Válido
                        }
                      ),
                      const SizedBox(height: 10),
                      // Campo 3: Age (entre 18 y 100 inclusive, teclado numérico)
                      TextFormField(
                        controller: _contAge,
                        keyboardType: TextInputType.number,
                        decoration: _estiloCampo("Age"),
                        validator: (value) {
                          if (value == null || value
                              .trim()
                              .isEmpty) {
                            return 'Introduce tu edad';
                          }
                          final edad = int.tryParse(value.trim());
                          if (edad == null || edad < 18 || edad > 100) {
                            return 'Debe estar comprendida entre 18 y 100';
                          }
                          return null; // Válido
                        }
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.gamepad,
                          color: Colors.blue,
                        ),
                        label: const Text(
                          "Go!!",
                          style: TextStyle(color: Colors.black),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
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
    );
  }
}
