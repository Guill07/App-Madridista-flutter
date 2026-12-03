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

  Future<List<Jugador>> _cargarJugadores() async {
    final datos = await _api.obtenerJugadores();
    return datos.map((item) => Jugador.fromJson(item)).toList();
  }

  @override
  void initState() {
    super.initState();
    _futuroJugadores = _cargarJugadores();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PLANTILLA'),
      ),
      body: FutureBuilder<List<Jugador>>(
        future: _futuroJugadores,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppTheme.azulOscuro),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Error al cargar la plantilla. Revisa tu conexión.'),
            );
          }

          final jugadores = snapshot.data ?? [];
          if (jugadores.isEmpty) {
            return const Center(child: Text('No hay jugadores disponibles.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: jugadores.length,
            itemBuilder: (context, index) {
              final jugador = jugadores[index];
              final tieneFoto = jugador.foto != null &&
                  jugador.foto!.isNotEmpty &&
                  jugador.foto != 'null';

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: const BorderSide(color: AppTheme.dorado, width: 1),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.azulOscuro,
                    foregroundColor: AppTheme.dorado,
                    backgroundImage: tieneFoto ? NetworkImage(jugador.foto!) : null,
                    child: !tieneFoto ? const Icon(Icons.person) : null,
                  ),
                  title: Text(
                    jugador.nombre,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.azulOscuro,
                    ),
                  ),
                  subtitle: Text('${jugador.posicion} • ${jugador.nacionalidad}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}