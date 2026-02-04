import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../pages/SearchPage.dart';
import '../pages/home.dart';
import '../pages/DetailsPage.dart'; // Asegúrate de crear este archivo

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', name: 'home', builder: (context, state) => const Home()),

    // RUTA DE BÚSQUEDA/FILTRO (Mantiene tu animación vertical)
    GoRoute(
      path: '/filtro',
      name: 'filtro',
      pageBuilder: (context, state) => CustomTransitionPage<void>(
        key: state.pageKey,
        child: const SearchPage(),
        transitionDuration: const Duration(milliseconds: 420),
        reverseTransitionDuration: const Duration(milliseconds: 320),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          final offsetTween = Tween<Offset>(
            begin: const Offset(0, 0.12),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOutCubic));
          return SlideTransition(
            position: animation.drive(offsetTween),
            child: FadeTransition(opacity: curved, child: child),
          );
        },
      ),
    ),

    // NUEVA RUTA DE DETALLES (Animación lateral suave)
    GoRoute(
      path: '/detalles',
      name: 'detalles',
      pageBuilder: (context, state) {
        // Recogemos los datos de la vivienda que pasamos por 'extra'
        final vivienda = state.extra as dynamic;

        return CustomTransitionPage<void>(
          key: state.pageKey,
          child: DetailsPage(vivienda: vivienda),
          transitionDuration: const Duration(milliseconds: 400),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // Transición de derecha a izquierda
            return SlideTransition(
              position: animation.drive(
                Tween<Offset>(
                  begin: const Offset(1.0, 0.0), // Empieza fuera a la derecha
                  end: Offset.zero,
                ).chain(CurveTween(curve: Curves.easeOutQuart)),
              ),
              child: FadeTransition(opacity: animation, child: child),
            );
          },
        );
      },
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('Página no encontrada')),
    body: Center(child: Text('Ruta no encontrada: ${state.uri}')),
  ),
);
