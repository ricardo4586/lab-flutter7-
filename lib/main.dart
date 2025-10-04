import 'package:flutter/material.dart';
import 'package:laboratorio_07/home_screen.dart'; // Asegúrate de que este archivo exista en 'lib/'
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  // Asegura que los widgets de Flutter estén inicializados antes de Supabase
  WidgetsFlutterBinding.ensureInitialized();
  
  // 🔑 INICIALIZACIÓN DE SUPABASE
  await Supabase.initialize(
    // ⬇️ CORRECCIÓN: La URL debe ser solo la URL base de tu proyecto.
    // El cliente de Supabase se encarga de construir las URLs de la API REST internamente.
    url: 'https://rbskjxfgrqpeaephmnrn.supabase.co', 
    
    // La Anon Public Key está correctamente copiada.
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJic2tqeGZncnFwZWFlcGhtbnJuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk1MzA5NjAsImV4cCI6MjA3NTEwNjk2MH0.BfWRuqkGJUSn7XvqkM3fw_A_FbXkBHvOJcU7oSrRIEs',
  );
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Laboratorio 07 - Supabase',
      // Establece ProductosPage como la pantalla de inicio
      home: ProductosPage(), 
    );
  }
}