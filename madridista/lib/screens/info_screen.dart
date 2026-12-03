import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  static const String _logoAsset = 'assets/images/emblema_madridista.png';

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

  Widget _tarjetaDato({
    required IconData icono,
    required String titulo,
    required String subtitulo,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF102242),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.dorado.withValues(alpha: 0.7),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppTheme.dorado.withValues(alpha: 0.45),
              ),
            ),
            child: Icon(icono, color: AppTheme.dorado, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    color: AppTheme.dorado,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitulo,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13.5,
                  ),
                ),
              ],
            ),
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
            const Text('INFORMACIÓN'),
          ],
        ),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF102242),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.dorado, width: 1.2),
                ),
                child: Row(
                  children: [
                    _construirLogo(alto: 64),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'MADRIDISTA',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.dorado,
                              letterSpacing: 0.6,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Aplicación para consultar partidos, detalles de encuentros y plantilla del Real Madrid.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              _tarjetaDato(
                icono: Icons.sports_soccer,
                titulo: 'Fuente de datos',
                subtitulo:
                    'TheSportsDB API (sujeta a disponibilidad y actualización de terceros).',
              ),
              const SizedBox(height: 12),
              _tarjetaDato(
                icono: Icons.code,
                titulo: 'Proyecto',
                subtitulo: 'App Madridista en Flutter',
              ),
            ],
          ),
        ),
      ),
    );
  }
}