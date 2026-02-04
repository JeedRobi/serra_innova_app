import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart'; // Importante para la navegación
import '../providers/vivienda_provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  bool _mostrarResultados = false;
  String _tipoSeleccionado = "Piso";
  String? _municipioSeleccionado;
  String _habitacionesSeleccionadas = "1";
  double _precioMaximo = 1000000;
  bool _hasAscensor = false;
  bool _hasGaraje = false;
  bool _hasMascotas = false;

  final List<String> _municipios = [
    "Valencia",
    "Torrent",
    "Paterna",
    "Sagunto",
    "Gandia",
  ];

  void _ejecutarBusqueda() {
    context.read<ViviendaProvider>().filtrar(
      tipo: _tipoSeleccionado,
      municipio: _municipioSeleccionado,
      habitaciones: _habitacionesSeleccionadas,
      precioMax: _precioMaximo,
      ascensor: _hasAscensor,
      garaje: _hasGaraje,
      mascotas: _hasMascotas,
    );
    setState(() => _mostrarResultados = true);
  }

  @override
  Widget build(BuildContext context) {
    final viviendas = context.watch<ViviendaProvider>().viviendasFiltradas;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('/images/fondo.png', fit: BoxFit.cover),
          ),
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 30),
                    child: Column(
                      children: [
                        Image.asset('/images/logo.png', height: 70),
                        const SizedBox(height: 15),
                        const Text(
                          'Tu nuevo hogar te espera',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: _buildFiltrosPanel(),
                  ),
                ),
                if (_mostrarResultados)
                  viviendas.isEmpty
                      ? const SliverToBoxAdapter(
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.all(50),
                              child: Text(
                                "Sin resultados para esta búsqueda",
                                style: TextStyle(color: Colors.white70),
                              ),
                            ),
                          ),
                        )
                      : SliverPadding(
                          padding: const EdgeInsets.all(20),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) =>
                                  PropertyCard(vivienda: viviendas[index]),
                              childCount: viviendas.length,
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

  // Panel de filtros (Se mantiene igual que tu original)
  Widget _buildFiltrosPanel() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.4),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel("¿DÓNDE BUSCAS?"),
              _buildDropdown(
                _municipioSeleccionado,
                "Selecciona Ciudad",
                _municipios,
                (val) => setState(() => _municipioSeleccionado = val),
              ),
              const SizedBox(height: 20),
              _buildLabel("TIPO DE PROPIEDAD"),
              Row(
                children: [
                  _buildTypeChip("Piso"),
                  const SizedBox(width: 10),
                  _buildTypeChip("Casa"),
                ],
              ),
              const SizedBox(height: 20),
              _buildLabel("HABITACIONES"),
              _buildDropdown(
                _habitacionesSeleccionadas,
                null,
                ["1", "2", "3", "4", "5+"],
                (val) => setState(() => _habitacionesSeleccionadas = val!),
              ),
              const SizedBox(height: 20),
              _buildLabel("PRECIO MÁXIMO: ${_precioMaximo.toInt()} €"),
              Slider(
                value: _precioMaximo,
                min: 50000,
                max: 1000000,
                divisions: 19,
                activeColor: Colors.cyanAccent,
                onChanged: (v) => setState(() => _precioMaximo = v),
              ),
              const SizedBox(height: 10),
              _buildLabel("EXTRAS"),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildExtraButton(
                      "Ascensor",
                      Icons.unfold_more_rounded,
                      _hasAscensor,
                      () => setState(() => _hasAscensor = !_hasAscensor),
                    ),
                    const SizedBox(width: 10),
                    _buildExtraButton(
                      "Garaje",
                      Icons.directions_car_filled_rounded,
                      _hasGaraje,
                      () => setState(() => _hasGaraje = !_hasGaraje),
                    ),
                    const SizedBox(width: 10),
                    _buildExtraButton(
                      "Mascotas",
                      Icons.pets_rounded,
                      _hasMascotas,
                      () => setState(() => _hasMascotas = !_hasMascotas),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _ejecutarBusqueda,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyanAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "BUSCAR",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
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

  // Widgets auxiliares
  Widget _buildLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.cyanAccent,
        fontSize: 10,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  Widget _buildDropdown(
    String? value,
    String? hint,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(hint ?? "", style: const TextStyle(color: Colors.white38)),
          isExpanded: true,
          dropdownColor: const Color(0xFF1A1A1A),
          style: const TextStyle(color: Colors.white),
          items: items
              .map((i) => DropdownMenuItem(value: i, child: Text(i)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildTypeChip(String label) {
    bool selected = _tipoSeleccionado == label;
    return GestureDetector(
      onTap: () => setState(() => _tipoSeleccionado = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? Colors.cyanAccent : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.black : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildExtraButton(
    String label,
    IconData icon,
    bool active,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: active ? Colors.cyanAccent : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: active ? Colors.black : Colors.cyanAccent,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(color: active ? Colors.black : Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

// NUEVO WIDGET DE TARJETA CON ANIMACIÓN HOVER Y NAVEGACIÓN
class PropertyCard extends StatefulWidget {
  final dynamic vivienda;
  const PropertyCard({super.key, required this.vivienda});

  @override
  State<PropertyCard> createState() => _PropertyCardState();
}

class _PropertyCardState extends State<PropertyCard> {
  bool _isHovered = false; // Estado para la animación

  @override
  Widget build(BuildContext context) {
    final v = widget.vivienda;
    String fileName = v['Imagen'].toString().split('/').last;
    String finalPath = "images/viviendas/$fileName";

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () =>
            context.pushNamed('detalles', extra: v), // Navegación GoRouter
        child: AnimatedScale(
          scale: _isHovered ? 1.02 : 1.0, // Expansión suave del 2%
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: Container(
            margin: const EdgeInsets.only(bottom: 25),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(_isHovered ? 0.6 : 0.4),
                  blurRadius: _isHovered ? 20 : 12,
                  offset: Offset(0, _isHovered ? 10 : 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(25),
                      ),
                      child: Image.asset(
                        finalPath,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 15,
                      right: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.cyanAccent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          "${v['Precio']} €",
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        v['Numero y Calle'] ?? "Dirección",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(
                            Icons.king_bed_outlined,
                            color: Colors.cyanAccent,
                            size: 20,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "${v['Habitaciones']} Hab.",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Icon(
                            Icons.square_foot,
                            color: Colors.cyanAccent,
                            size: 20,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "${v['Metros cuadrados']} m²",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        v['Descripción'] ?? "",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 13,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
