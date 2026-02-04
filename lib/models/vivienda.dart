import 'dart:convert';
import 'package:flutter/foundation.dart' show Uint8List;
import 'municipios.dart';

class Vivienda {
  final String calle;
  final String tipo;
  final int precio;
  final int habitaciones;
  final bool estado;
  final int metrosCuadrados;
  final String calificacion;
  final bool discapacitados;
  final int codigoPostal;
  final bool ascensor;
  final bool garaje;
  final bool trastero;
  final bool mascotas;
  final String certificado;
  final String descripcion;
  final Uint8List imagen;

  Vivienda({
    required this.calle,
    required this.tipo,
    required this.precio,
    required this.habitaciones,
    required this.estado,
    required this.metrosCuadrados,
    required this.calificacion,
    required this.discapacitados,
    required this.codigoPostal,
    required this.ascensor,
    required this.garaje,
    required this.trastero,
    required this.mascotas,
    required this.certificado,
    required this.descripcion,
    required this.imagen,
  });

  /// Obtiene el municipio basado en el código postal
  Municipio? getMunicipio(List<Municipio> municipios) {
    try {
      return municipios.firstWhere((m) => m.codigoPostal == codigoPostal);
    } catch (e) {
      return null;
    }
  }

  /// Obtiene el barrio basado en el código postal
  String? getBarrio(List<Municipio> municipios) {
    return getMunicipio(municipios)?.barrio;
  }

  /// Obtiene el nombre del municipio basado en el código postal
  String? getNombreMunicipio(List<Municipio> municipios) {
    return getMunicipio(municipios)?.nombre;
  }

  /// Convierte la Vivienda a un Map (JSON)
  Map<String, dynamic> toJson() {
    return {
      'calle': calle,
      'tipo': tipo,
      'precio': precio,
      'habitaciones': habitaciones,
      'estado': estado,
      'metrosCuadrados': metrosCuadrados,
      'calificacion': calificacion,
      'discapacitados': discapacitados,
      'codigoPostal': codigoPostal,
      'ascensor': ascensor,
      'garaje': garaje,
      'trastero': trastero,
      'mascotas': mascotas,
      'certificado': certificado,
      'descripcion': descripcion,
      'imagen': base64Encode(imagen),
    };
  }

  /// Crea una Vivienda desde un Map (JSON)
  factory Vivienda.fromJson(Map<String, dynamic> json) {
    return Vivienda(
      calle: json['calle'] as String,
      tipo: json['tipo'] as String,
      precio: json['precio'] as int,
      habitaciones: json['habitaciones'] as int,
      estado: json['estado'] as bool,
      metrosCuadrados: json['metrosCuadrados'] as int,
      calificacion: json['calificacion'] as String,
      discapacitados: json['discapacitados'] as bool,
      codigoPostal: json['codigoPostal'] as int,
      ascensor: json['ascensor'] as bool,
      garaje: json['garaje'] as bool,
      trastero: json['trastero'] as bool,
      mascotas: json['mascotas'] as bool,
      certificado: json['certificado'] as String,
      descripcion: json['descripcion'] as String,
      imagen: base64Decode(json['imagen'] as String),
    );
  }
}
