import 'package:flutter/material.dart';
import '../models/jugador_model.dart';
import '../models/partido_model.dart';
import '../themes/app_theme.dart';

class DetallesScreen extends StatelessWidget {
  const DetallesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;

    String titulo = 'Detalles';
    String subtitulo = '';
    String idTexto = '';
    String descripcion = 'Sin detalles disponibles.';
    String? imagenUrl;

    if (args is Partido) {
      titulo = args.titulo;
      subtitulo = 'Fecha: ${args.fecha} | Resultado: ${args.resultado}';
      idTexto = 'ID Partido: ${args.id}';
      descripcion = args.descripcion;
      imagenUrl = args.thumb;
    } else if (args is Jugador) {
      titulo = args.nombre;
      subtitulo = '${args.posicion} - ${args.nacionalidad}';
      idTexto = 'ID Jugador: ${args.id}';
      descripcion = args.descripcion;
      imagenUrl = args.foto;
    }

    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imagenUrl != null && imagenUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  imagenUrl,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            const SizedBox(height: 14),
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.azulOscuro,
              ),
            ),
            if (subtitulo.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                subtitulo,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            if (idTexto.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                idTexto,
                style: const TextStyle(fontSize: 13, color: Colors.black54),
              ),
            ],
            const Divider(height: 24, color: AppTheme.dorado),
            Text(
              descripcion,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
