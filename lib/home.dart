/*
[] TODO: Añadir los elementos para desarrollar la interfaz sin estilos.
[] TODO: Añadir estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[] TODO: Estilo de los campos de entrada cambian cuando tienen el foco. 
[] TODO: Añadir para el primer campo de entrada la validación. Su valor debe tener entre 
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[] TODO: Añadir para el segundo campo de entrada la validación. Su valor debe tener entre 
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[] TODO: Añadir para el tercer campo de entrada la validación. La edad introducida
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
  var _contName;
  var _contLastName;
  var _contAge;

  @override
  void dispose() {
    _contName.dispose();
    _contLastName.dispose();
    _contAge.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Glass Tile Game"),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 100.0),
        child: Column(
          children: [
            Expanded(child: Image.asset("assets/images/logo.png")),
            Expanded(
                child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _contName,
                    decoration: InputDecoration(
                      labelText: "First Name",
                      hintText: "First Name",
                    ),
                  ),
                  TextFormField(
                    controller: _contLastName,
                    decoration: InputDecoration(
                      labelText: "Last Name",
                      hintText: "Last Name",
                    ),
                  ),
                  TextFormField(
                    controller: _contAge,
                    decoration: InputDecoration(
                      labelText: "Age",
                      hintText: "Age",
                    ),
                  )
                ],
              ),
            ))
          ],
        ),
      ),
    );
  }
}
