import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _flashController;

  @override
  void initState() {
    super.initState();
    // Controlador para el destello inclinado
    _flashController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
  }

  @override
  void dispose() {
    _flashController.dispose();
    super.dispose();
  }

  void _onEnter(PointerEvent details) {
    setState(() => _isHovered = true);
    _flashController.forward(from: 0.0); // Dispara el destello
  }

  void _onExit(PointerEvent details) {
    setState(() => _isHovered = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fondo
          Positioned.fill(
            child: Image.asset('assets/images/fondo.png', fit: BoxFit.cover),
          ),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo (Mantenemos el estilo anterior)
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Image.asset('assets/images/logo.png', height: 180),
                    ),
                  ),
                ),

                const SizedBox(height: 80),

                // BOTÓN ANIMADO
                MouseRegion(
                  onEnter: _onEnter,
                  onExit: _onExit,
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => context.goNamed('filtro'),
                    child: AnimatedScale(
                      scale: _isHovered ? 1.08 : 1.0, // El botón crece un poco
                      duration: const Duration(milliseconds: 200),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        clipBehavior: Clip
                            .antiAlias, // Importante para que el destello no se salga
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: _isHovered
                                ? Colors.white
                                : Colors.white.withOpacity(0.5),
                            width: _isHovered ? 1.5 : 0.8, // Ilumina los bordes
                          ),
                          boxShadow: [
                            if (_isHovered)
                              BoxShadow(
                                color: Colors.white.withAlpha(50),
                                blurRadius: 15,
                                spreadRadius: 2,
                              ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            // Cuerpo del botón
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 50,
                                vertical: 18,
                              ),
                              color: Colors.black.withOpacity(0.2),
                              child: const Text(
                                'EMPEZAR A BUSCAR',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 3.0,
                                ),
                              ),
                            ),

                            // EFECTO DESTELLO (Línea inclinada de carga)
                            AnimatedBuilder(
                              animation: _flashController,
                              builder: (context, child) {
                                return Positioned.fill(
                                  child: FractionalTranslation(
                                    // Mueve el destello de -1.5 a 1.5 del ancho del botón
                                    translation: Offset(
                                      -1.5 + (_flashController.value * 3),
                                      0,
                                    ),
                                    child: Transform.rotate(
                                      angle: 0.5, // Inclinación de la línea
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.white.withOpacity(0.0),
                                              Colors.white.withOpacity(
                                                0.4,
                                              ), // La línea de color
                                              Colors.white.withOpacity(0.0),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
