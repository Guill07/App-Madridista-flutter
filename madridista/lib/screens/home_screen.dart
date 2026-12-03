import 'package:flutter/material.dart';
import '../models/partido_model.dart';
import '../routes/app_routes.dart';
import '../services/real_madrid_api.dart';
import '../themes/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final RealMadridApi _api = RealMadridApi();
  late Future<List<Partido>> _futuroPartidos;

  @override
  void initState() {
    super.initState();
    _futuroPartidos = _api.obtenerPartidos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MADRIDISTA'),
        actions: [
          IconButton(
            icon: const Icon(Icons.groups),
            tooltip: 'Plantilla',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.plantilla),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Info',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.info),
          ),
        ],
      ),
      body: FutureBuilder<List<Partido>>(
        future: _futuroPartidos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppTheme.azulOscuro),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Error al cargar los partidos. Revisa tu conexión.'),
            );
          }

          final partidos = snapshot.data ?? [];
          if (partidos.isEmpty) {
            return const Center(child: Text('No hay partidos disponibles.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: partidos.length,
            itemBuilder: (context, index) {
              final partido = partidos[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: const BorderSide(color: AppTheme.dorado, width: 1),
                ),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppTheme.azulOscuro,
                    foregroundColor: AppTheme.dorado,
                    child: Icon(Icons.sports_soccer),
                  ),
                  title: Text(
                    partido.titulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.azulOscuro,
                    ),
                  ),
                  subtitle: Text('Fecha: ${partido.fecha}'),
                  trailing: Text(
                    partido.resultado,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.azulOscuro,
                    ),
                  ),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.detalles,
                      arguments: partido,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
