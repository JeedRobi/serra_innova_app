import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetailsPage extends StatelessWidget {
  final dynamic vivienda;

  const DetailsPage({super.key, required this.vivienda});

  @override
  Widget build(BuildContext context) {
    if (vivienda == null)
      return const Scaffold(body: Center(child: Text("Sin datos")));

    String fileName = vivienda['Imagen'].toString().split('/').last;
    String imagePath = "images/viviendas/$fileName";

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: CustomScrollView(
        slivers: [
          // HEADER CON IMAGEN Y BOTÓN VOLVER
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            backgroundColor: const Color(0xFF1E1E1E),
            leading: IconButton(
              icon: const CircleAvatar(
                backgroundColor: Colors.black54,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              onPressed: () => context.pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(imagePath, fit: BoxFit.cover),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TÍTULO Y PRECIO
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              vivienda['Numero y Calle'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Valencia, CP: ${vivienda['Codigo Postal']}",
                              style: const TextStyle(
                                color: Colors.cyanAccent,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        "${vivienda['Precio']} €",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const Divider(color: Colors.white10, height: 40),

                  // RESUMEN TÉCNICO EN GRID
                  const Text(
                    "FICHA TÉCNICA",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 15),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 3,
                    children: [
                      _buildDetailTile(
                        "Construcción",
                        "${vivienda['Año de construcción']}",
                      ),
                      _buildDetailTile(
                        "Estado",
                        "${vivienda['Estado']}".toUpperCase(),
                      ),
                      _buildDetailTile(
                        "Energía",
                        "Clase ${vivienda['Calificacion Energetica']}",
                        isEnergy: true,
                      ),
                      _buildDetailTile(
                        "Tipo",
                        "${vivienda['Tipo de Vivienda']}",
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // CARACTERÍSTICAS PRINCIPALES
                  _buildQuickInfo(vivienda),

                  const SizedBox(height: 30),

                  // DESCRIPCIÓN
                  const Text(
                    "SOBRE ESTA PROPIEDAD",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    vivienda['Descripción'],
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // EQUIPAMIENTO (Basado en los booleanos del JSON)
                  const Text(
                    "EQUIPAMIENTO",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      if (vivienda['Ascensor'])
                        _buildChip("Ascensor", Icons.elevator),
                      if (vivienda['Garaje'])
                        _buildChip("Garaje", Icons.directions_car),
                      if (vivienda['Trastero'])
                        _buildChip("Trastero", Icons.inventory_2),
                      if (vivienda['Mascotas'])
                        _buildChip("Mascotas OK", Icons.pets),
                      if (vivienda['Adaptado para discapacitados'])
                        _buildChip("Adaptado", Icons.accessible),
                    ],
                  ),

                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
      // BOTÓN FLOTANTE DE CONTACTO
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        height: 60,
        child: FloatingActionButton.extended(
          backgroundColor: Colors.cyanAccent,
          onPressed: () {}, // Aquí iría la lógica de contacto
          label: const Text(
            "CONTACTAR AHORA",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }

  // --- WIDGETS AUXILIARES ---

  Widget _buildDetailTile(String title, String value, {bool isEnergy = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(color: Colors.white38, fontSize: 12),
        ),
        Text(
          value,
          style: TextStyle(
            color: isEnergy ? Colors.greenAccent : Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickInfo(dynamic v) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _infoItem(Icons.king_bed_outlined, "${v['Habitaciones']} Hab."),
          _infoItem(Icons.square_foot, "${v['Metros cuadrados']} m²"),
        ],
      ),
    );
  }

  Widget _infoItem(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: Colors.cyanAccent, size: 24),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white24),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white54, size: 16),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
