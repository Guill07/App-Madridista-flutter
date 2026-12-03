import 'package:flutter/material.dart';
import '../models/jugador_model.dart';
import '../services/real_madrid_api.dart';
import '../themes/app_theme.dart';

class PlantillaScreen extends StatefulWidget {
  const PlantillaScreen({super.key});

  @override
  State<PlantillaScreen> createState() => _PlantillaScreenState();
}

class _PlantillaScreenState extends State<PlantillaScreen> {
  final RealMadridApi _api = RealMadridApi();
  late Future<List<Jugador>> _futuroJugadores;

  static const String _logoAsset = 'assets/images/emblema_madridista.png';

  Future<List<Jugador>> _cargarJugadores() async {
    final datos = await _api.obtenerJugadores();
    return datos.map((item) => Jugador.fromJson(item)).toList();
  }

  @override
  void initState() {
    super.initState();
    _futuroJugadores = _cargarJugadores();
  }

  void _recargar() {
    setState(() {
      _futuroJugadores = _cargarJugadores();
    });
  }

  Widget _construirLogo({required double alto}) {
    return Image.asset(
      _logoAsset,
      height: alto,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => Icon(
        Icons.shield,
        color: AppTheme.dorado,
        size: alto,
      ),
    );
  }

  Widget _tarjetaJugador(Jugador jugador) {
    final tieneFoto = jugador.foto != null &&
        jugador.foto!.isNotEmpty &&
        jugador.foto != 'null';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF102242),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.dorado.withValues(alpha: 0.65),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.white.withValues(alpha: 0.08),
            foregroundColor: AppTheme.dorado,
            backgroundImage: tieneFoto ? NetworkImage(jugador.foto!) : null,
            child: !tieneFoto ? const Icon(Icons.person) : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  jugador.nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 14.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${jugador.posicion} •${jugador.nacionalidad}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          const Icon(
            Icons.sports_soccer,
            color: AppTheme.dorado,
            size: 18,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1326),
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _construirLogo(alto: 26),
            const SizedBox(width: 10),
            const Text('PLANTILLA'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar',
            onPressed: _recargar,
          ),
        ],
      ),
      body: FutureBuilder<List<Jugador>>(
        future: _futuroJugadores,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppTheme.dorado),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Error al cargar la plantilla. Revisa tu conexión.',
                    style: TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _recargar,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final jugadores = snapshot.data ?? [];
          if (jugadores.isEmpty) {
            return const Center(
              child: Text(
                'No hay jugadores disponibles.',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final columnas = constraints.maxWidth >= 900 ? 2 : 1;

              return Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1320),
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: const Color(0xFF102242),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppTheme.dorado,
                            width: 1.2,
                          ),
                        ),
                        child: Row(
                          children: [
                            _construirLogo(alto: 50),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'PLANTILLA DEL EQUIPO',
                                    style: TextStyle(
                                      color: AppTheme.dorado,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    '${jugadores.length} jugadores registrados en la plantilla',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: jugadores.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columnas,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: 82,
                        ),
                        itemBuilder: (context, index) {
                          return _tarjetaJugador(jugadores[index]);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}