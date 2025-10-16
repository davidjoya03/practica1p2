import 'package:flutter/material.dart';
import 'package:practica1p2/widget2/pagina2a.dart';

class Pagina2a extends StatefulWidget {
  final String usuario2;
  final String password2;

  const Pagina2a({super.key,
  required this.usuario2,
  required this.password2,
  });

  @override
  State<Pagina2a> createState() {
    return otra();
  }
}
class otra extends State<Pagina2a> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pagina 2"),
      )
    );
  }
}