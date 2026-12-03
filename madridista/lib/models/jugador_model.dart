class Jugador {
  final String id;
  final String nombre;
  final String posicion;
  final String nacionalidad;
  final String? foto;
  final String descripcion;

  Jugador({
    required this.id,
    required this.nombre,
    required this.posicion,
    required this.nacionalidad,
    this.foto,
    required this.descripcion,
  });

  factory Jugador.fromJson(Map<String, dynamic> json) {
    final desc = json['strDescriptionEN']?.toString() ?? '';

    return Jugador(
      id: json['idPlayer']?.toString() ?? '',
      nombre: json['strPlayer']?.toString() ?? 'Jugador',
      posicion: json['strPosition']?.toString() ?? 'Sin posición',
      nacionalidad: json['strNationality']?.toString() ?? 'Desconocida',
      foto: (json['strCutout'] ?? json['strThumb'])?.toString(),
      descripcion:
          desc.isNotEmpty ? desc : 'Jugador de la plantilla del Real Madrid.',
    );
  }
}
