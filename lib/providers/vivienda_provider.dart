import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ViviendaProvider extends ChangeNotifier {
  List<dynamic> _todasLasViviendas = [];
  List<dynamic> _viviendasFiltradas = [];

  List<dynamic> get viviendasFiltradas => _viviendasFiltradas;

  Future<void> cargarJson() async {
    try {
      final String respuesta = await rootBundle.loadString(
        'assets/data/viviendas.json',
      );
      final List<dynamic> data = json.decode(respuesta);
      _todasLasViviendas = data;
      _viviendasFiltradas = data;
      notifyListeners();
      debugPrint("Cargadas ${_todasLasViviendas.length} viviendas");
    } catch (e) {
      debugPrint("Error cargando JSON: $e");
    }
  }

  void filtrar({
    required String tipo,
    String? municipio,
    required String habitaciones,
    required double precioMax,
    required bool ascensor,
    required bool garaje,
    required bool mascotas,
  }) {
    _viviendasFiltradas = _todasLasViviendas.where((v) {
      // Filtro Tipo
      final bool matchTipo =
          v['Tipo de Vivienda'].toString().toLowerCase() == tipo.toLowerCase();

      // Filtro Precio
      final bool matchPrecio = (v['Precio'] as num) <= precioMax;

      // Filtro Habitaciones (Maneja el caso "5+")
      int reqHab = int.tryParse(habitaciones.replaceAll('+', '')) ?? 0;
      int vHab = v['Habitaciones'] as int;
      bool matchHab = habitaciones.contains('+')
          ? vHab >= reqHab
          : vHab == reqHab;

      // Filtros Booleanos (Solo si el usuario los marca como requeridos)
      final bool matchAscensor = !ascensor || v['Ascensor'] == true;
      final bool matchGaraje = !garaje || v['Garaje'] == true;
      final bool matchMascotas = !mascotas || v['Mascotas'] == true;

      return matchTipo &&
          matchPrecio &&
          matchHab &&
          matchAscensor &&
          matchGaraje &&
          matchMascotas;
    }).toList();

    notifyListeners();
  }
}
