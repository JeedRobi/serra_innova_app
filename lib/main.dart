import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/vivienda_provider.dart';
import 'routes/rutas.dart'; // Asegúrate de que la ruta sea correcta

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final viviendaProvider = ViviendaProvider();
  await viviendaProvider.cargarJson();

  runApp(
    ChangeNotifierProvider(
      create: (_) => viviendaProvider,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router, // Usamos el router de tu carpeta 'rutas'
      title: 'Serrainnova',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
      ),
    );
  }
}
