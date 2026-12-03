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

  static const String _logoAsset = 'assets/images/emblema_madridista.png';

  @override
  void initState() {
    super.initState();
    _futuroPartidos = _api.obtenerPartidos();
  }

  void _recargar() {
    setState(() {
      _futuroPartidos = _api.obtenerPartidos();
    });
  }

  bool _esPorJugar(String resultado) {
    final limpio = resultado.trim().toLowerCase();
    return limpio.isEmpty ||
        limpio.contains('por jugar') ||
        limpio.contains('vs') ||
        limpio == '-';
  }

  Widget _construirLogo({required double alto}) {
    return Image.asset(
      _logoAsset,
      height: alto,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        debugPrint('No se pudo cargar $_logoAsset -> $error');
        return Icon(
          Icons.shield,
          color: AppTheme.dorado,
          size: alto,
        );
      },
    );
  }

  Widget _badgeResultado(String resultado) {
    final limpio = resultado.trim();
    final porJugar = _esPorJugar(limpio);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: porJugar
            ? AppTheme.dorado.withValues(alpha: 0.16)
            : AppTheme.dorado,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.dorado, width: 1),
      ),
      child: Text(
        limpio.isEmpty ? 'Por jugar' : limpio,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
          color: porJugar ? AppTheme.dorado : AppTheme.azulOscuro,
        ),
      ),
    );
  }

  Widget _tarjetaPartido(BuildContext context, Partido partido) {
    return Material(
      color: const Color(0xFF102242),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.pushNamed(
            context,
            AppRoutes.detalles,
            arguments: partido,
          );
        },
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.dorado.withValues(alpha: 0.65),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white.withValues(alpha: 0.08),
                foregroundColor: AppTheme.dorado,
                child: const Icon(Icons.sports_soccer, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      partido.titulo,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          size: 12,
                          color: Colors.white60,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          partido.fecha,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _badgeResultado(partido.resultado),
              const SizedBox(width: 4),
              const Icon(
                Icons.chevron_right,
                color: AppTheme.dorado,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cabeceraCompleta(BuildContext context, List<Partido> partidos) {
    final total = partidos.length;
    final porJugar = partidos.where((p) => _esPorJugar(p.resultado)).length;
    final jugados = total - porJugar;

    Partido? proximo;
    for (final p in partidos) {
      if (_esPorJugar(p.resultado)) {
        proximo = p;
        break;
      }
    }
    proximo ??= partidos.isNotEmpty ? partidos.last : null;

    Widget statBox(String titulo, String valor) {
      return Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: AppTheme.dorado.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 11.5,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                valor,
                style: const TextStyle(
                  color: AppTheme.dorado,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF102242),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.dorado, width: 1.2),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _construirLogo(alto: 54),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'MADRIDISTA • CENTRO DE PARTIDOS',
                      style: TextStyle(
                        color: AppTheme.dorado,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      proximo != null
                          ? 'Próximo: ${proximo.titulo} (${proximo.fecha})'
                          : 'Consulta resultados y detalles de cada encuentro',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.plantilla),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.dorado,
                  side: const BorderSide(color: AppTheme.dorado),
                ),
                icon: const Icon(Icons.groups, size: 18),
                label: const Text('Plantilla'),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.info),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white38),
                ),
                icon: const Icon(Icons.info_outline, size: 18),
                label: const Text('Info'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              statBox('Partidos en lista', '$total'),
              const SizedBox(width: 10),
              statBox('Finalizados', '$jugados'),
              const SizedBox(width: 10),
              statBox('Por jugar', '$porJugar'),
            ],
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
            _construirLogo(alto: 28),
            const SizedBox(width: 10),
            const Text('MADRIDISTA'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar',
            onPressed: _recargar,
          ),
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
              child: CircularProgressIndicator(color: AppTheme.dorado),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Error al cargar los partidos. Revisa tu conexión.',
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

          final partidos = snapshot.data ?? [];
          if (partidos.isEmpty) {
            return const Center(
              child: Text(
                'No hay partidos disponibles.',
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
                      _cabeceraCompleta(context, partidos),
                      const SizedBox(height: 18),
                      const Text(
                        'ENCUENTROS',
                        style: TextStyle(
                          color: AppTheme.dorado,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: partidos.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columnas,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: 84,
                        ),
                        itemBuilder: (context, index) {
                          return _tarjetaPartido(context, partidos[index]);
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