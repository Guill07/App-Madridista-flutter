import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/partido_model.dart';

class RealMadridApi {
  static const String _baseUrl = 'https://www.thesportsdb.com/api/v1/json/123';
  static const String _teamId = '133738';

  Future<List<Partido>> obtenerPartidos() async {
    final ultimosUrl = Uri.parse('$_baseUrl/eventslast.php?id=$_teamId');
    final proximosUrl = Uri.parse('$_baseUrl/eventsnext.php?id=$_teamId');

    final resUltimos = await http.get(ultimosUrl);
    final resProximos = await http.get(proximosUrl);

    final List<Partido> partidos = [];

    if (resUltimos.statusCode == 200) {
      final data = jsonDecode(resUltimos.body) as Map<String, dynamic>;
      final lista = data['results'];
      if (lista is List) {
        for (final item in lista) {
          if (item is Map) {
            partidos.add(Partido.fromJson(Map<String, dynamic>.from(item)));
          }
        }
      }
    }

    if (resProximos.statusCode == 200) {
      final data = jsonDecode(resProximos.body) as Map<String, dynamic>;
      final lista = data['events'];
      if (lista is List) {
        for (final item in lista) {
          if (item is Map) {
            partidos.add(Partido.fromJson(Map<String, dynamic>.from(item)));
          }
        }
      }
    }

    return partidos;
  }

  Future<List<Map<String, dynamic>>> obtenerJugadores() async {
    final url = Uri.parse('$_baseUrl/lookup_all_players.php?id=$_teamId');
    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final lista = data['player'];
      if (lista is List) {
        return lista
            .whereType<Map>()
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
      }
    }

    return [];
  }
}
