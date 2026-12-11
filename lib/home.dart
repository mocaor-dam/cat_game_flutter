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

class Home extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => HomeState();
}

class HomeState extends State<Home>{
  final _formKey = GlobalKey<FormState>();
  var _contUsuario;
  var _contPassword;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(child: Image.asset("assets/images/logo.png")),
            Expanded(child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        labelText: "First Name",
                        hintText: "First Name",
                      )
                    )
                  ],
            )))
          ]
        ),
      ),
    );
  }

}

