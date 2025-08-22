import 'dart:convert';

class PersonaApiModel {
  final String cedula;
  final String nombre;
  final String genero;
  final String fechaNacimiento;
  final String estadoCivil;
  final String conyuge;
  final String nacionalidad;
  final String fechaCedulacion;
  final String lugarDomicilio;
  final String calleDomicilio;
  final String numeracionDomicilio;
  final String nombreMadre;
  final String nombrePadre;
  final String lugarNacimiento;
  final String instruccion;
  final String profesion;

  PersonaApiModel({
    required this.cedula,
    required this.nombre,
    required this.genero,
    required this.fechaNacimiento,
    required this.estadoCivil,
    required this.conyuge,
    required this.nacionalidad,
    required this.fechaCedulacion,
    required this.lugarDomicilio,
    required this.calleDomicilio,
    required this.numeracionDomicilio,
    required this.nombreMadre,
    required this.nombrePadre,
    required this.lugarNacimiento,
    required this.instruccion,
    required this.profesion,
  });

  factory PersonaApiModel.fromJson(Map<String, dynamic> json) {
    return PersonaApiModel(
      cedula: json["cedula"],
      nombre: json["nombre"],
      genero: json["genero"],
      fechaNacimiento: json["fechaNacimiento"],
      estadoCivil: json["estadoCivil"],
      conyuge: json["conyuge"],
      nacionalidad: json["nacionalidad"],
      fechaCedulacion: json["fechaCedulacion"],
      lugarDomicilio: json["lugarDomicilio"],
      calleDomicilio: json["calleDomicilio"],
      numeracionDomicilio: json["numeracionDomicilio"],
      nombreMadre: json["nombreMadre"],
      nombrePadre: json["nombrePadre"],
      lugarNacimiento: json["lugarNacimiento"],
      instruccion: json["instruccion"],
      profesion: json["profesion"],
    );
  }
}
