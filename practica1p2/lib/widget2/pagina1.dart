import 'package:flutter/material.dart';
import 'package:practica1p2/widget2/pagina2a.dart';


class Pagina1 extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return disenio();
  }

}

class disenio extends State<Pagina1> {
  final TextEditingController usuario = TextEditingController();
  final TextEditingController password = TextEditingController();


  void enviar(){
    final String u = usuario.text;
    final String p = password.text;
    setState(() {
      {
                  Navigator.push(
                    //navigator.pushReplacement  para que no se pueda retornar a la pagina 1
                    context,
                    MaterialPageRoute(
                      builder: (context) => Pagina2a(
                        usuario2 : u,
                        password2 : p,
                      ),
                      ),
                  );
                }
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pagina 2"),
        
        backgroundColor: Colors.blue,
        
      ),
      body: Padding(
        padding:EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Text("login"),
            ),
            SizedBox(
              height: 20,
            ),
            TextField(
              controller: usuario,
              decoration: InputDecoration(
                labelText: "usuario",
              ),
            ),
            TextField(
              controller: password,
              decoration: InputDecoration(
                labelText: "password",
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:enviar,
                child: Text("aceptar"),
              ),
            )
          ],
        ),
      ),
    );
  }
}