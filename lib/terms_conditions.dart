/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras. 
[] TODO: El botón aparece cuando el usuario lee el contenido completo del texto. 
[] TOOD: Funcionalidad del slider. 
[] TODO: Mi código es legible y está bien comentando.
 */



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_cat_game/data/data_avatar.dart';
import 'package:flutter_lorem/flutter_lorem.dart';

class TermsConditions extends StatefulWidget {

  final String firstName;
  final String lastName;
  final int age;

  const TermsConditions({
    Key? key,
    this.firstName = '',
    this.lastName = '',
    this.age = 18,
  }) : super(key: key);

  @override
  State<TermsConditions> createState() => _TermsConditionsState();

}

class _TermsConditionsState extends State<TermsConditions>{

  final ScrollController _scrollController = ScrollController();

  final String _textoTerminos;

  bool _haLeidoTodo = false;

  double _numRivales = 1;

  final int _maxRivales;

  @override
  void initState(){
    super.initState();

    _textoTerminos = lorem(paragraphs: 10, words: 1000);

    _maxRivales = DataAvatar.rawData.length - 1;

    _numRivales = (_maxRivales / 2).roundToDouble();

    _scrollController.addListener(_comprobarFinalScroll);
  }


  /// Comprueba si el scroll ha alcanzado el límite inferior
  void _comprobarFinalScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 10) {
      if (!_haLeidoTodo) {
        setState(() {
          _haLeidoTodo = true;
        });
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_comprobarFinalScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(176, 32, 77, 1),
        title: Text("Terminos y condiciones", style: TextStyle(color: Colors.white),),
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          if(_haLeidoTodo){
            IconButton(
              icon: Icon(Icons.gamepad, color: Color.fromRGBO(239, 56, 103, 1),), onPressed: () { 
                Navigator.push(context,
                    MaterialPageRoute(
                        builder: (context) => SelectAvatar(
                          numOpponents: _numRivales.toInt(),)));
            },
            ),
            
          }
        ],
      ),
    );
  }

}