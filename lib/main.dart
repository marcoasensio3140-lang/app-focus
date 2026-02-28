import 'package:firebase_core/firebase_core.dart';
import 'package:focus_app/firebase_options.dart';
import 'login.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();//asegura q flutter este listo antes de ejecutar codigo asincrono

await Firebase.initializeApp( 
    options: DefaultFirebaseOptions.currentPlatform,
);//inicializa firebase usando la configuracion del proyecto

  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('es_ES', null);

  runApp(const MyApp());//Ejecuta la app, iniciando desde el widget myapp

}



class MyApp extends StatelessWidget {

  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      title: 'FOCUS',

      debugShowCheckedModeBanner: false,//oculta la etiqueta debug

      theme: ThemeData(
        primarySwatch: Colors.deepPurple,

        scaffoldBackgroundColor: const Color(0xFF8E44AD),
      ),
      home: const Login(),//la primera pantalla va a ser el login 
    );

  }

}