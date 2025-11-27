import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.teal,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              CircleAvatar(
                radius: 50.0,
                backgroundColor: Colors.white,
                backgroundImage: NetworkImage('https://i.pravatar.cc/300'),
              ),
              Text(
                'Poner Nombre',
                style: TextStyle(
                  fontFamily: 'Pacifico',
                  fontSize: 40.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Flutter Developer',
                style: TextStyle(
                  fontFamily: 'Source Sans Pro',
                  color: Colors.teal.shade100,
                  fontSize: 20.0,
                  letterSpacing: 2.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 20.0,
                width: 220.0,
                child: Divider(
                  color: Colors.teal.shade100,
                ),
              ),
              Card(
  margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
  child: ListTile(
    leading: Icon(
      Icons.phone,
      color: Colors.teal,
    ),
    // AHORA EL 'title' CONTIENE UN COLUMN QUE TIENE MÚLTIPLES TEXTOS
    title: Column(
      // Esto alinea los textos al inicio (izquierda)
      crossAxisAlignment: CrossAxisAlignment.start, 
      // Esto asegura que la columna ocupe solo el espacio necesario 
      mainAxisSize: MainAxisSize.min, 
      children: <Widget>[
        Text(
          '+52 123 456 7890',
          style: TextStyle(
            color: Colors.teal.shade900,
            fontSize: 20.0,
          ),
        ),
        // Opcional: añade un pequeño espacio entre los números
        SizedBox(height: 2.0), 
        Text(
          '+52 123 456 7860 (Oficina)',
          style: TextStyle(
            color: Colors.teal.shade700,
            fontSize: 16.0, // Un poco más pequeño para diferenciar
          ),
        ),
      ],
    ),
  ),
),
              Card(
                margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.email,
                    color: Colors.teal,
                  ),

                  title: Text(
                    'hola@flutter.com',
                    style: TextStyle(
                      color: Colors.teal.shade900,
                      fontSize: 20.0
                    ),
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
