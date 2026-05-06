import 'package:flutter/material.dart';
import '../../telas/tela_principal.dart';
import '../../telas/tela_detalhes.dart';

void main() {
  runApp(const AppUniEventos());
}

class AppUniEventos extends StatelessWidget {
  const AppUniEventos({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniEventos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A3A6B),
          primary: const Color(0xFF1A3A6B),
          secondary: const Color(0xFFE8A020),
          surface: const Color(0xFFF5F7FA),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE8A020),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (contexto) => const TelaPrincipal(),
        '/detalhes': (contexto) => const TelaDetalhes(),
      },
    );
  }
}
