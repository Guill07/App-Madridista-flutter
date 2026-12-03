class Partido {
  final String id;
  final String titulo;
  final String fecha;
  final String resultado;
  final String descripcion;
  final String? thumb;

  Partido({
    required this.id,
    required this.titulo,
    required this.fecha,
    required this.resultado,
    required this.descripcion,
    this.thumb,
  });

  factory Partido.fromJson(Map<String, dynamic> json) {
    final local = json['strHomeTeam']?.toString() ?? 'Real Madrid';
    final visita = json['strAwayTeam']?.toString() ?? 'Rival';
    final golesLocal = json['intHomeScore'];
    final golesVisita = json['intAwayScore'];
    final desc = json['strDescriptionEN']?.toString() ?? '';

    final marcador = (golesLocal != null && golesVisita != null)
        ? '$golesLocal - $golesVisita'
        : 'Por jugar';

    return Partido(
      id: json['idEvent']?.toString() ?? '',
      titulo: '$local vs $visita',
      fecha: json['dateEvent']?.toString() ?? 'Sin fecha',
      resultado: marcador,
      descripcion: desc.isNotEmpty ? desc : 'Partido oficial del Real Madrid.',
      thumb: json['strThumb']?.toString(),
    );
  }
}
