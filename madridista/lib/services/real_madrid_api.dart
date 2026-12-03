import 'dart:async';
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
      final data = jsonDecode(resUltimos.body);
      final List lista = data['results'] ?? [];
      for (var item in lista) {
        partidos.add(Partido.fromJson(item));
      }
    }

    if (resProximos.statusCode == 200) {
      final data = jsonDecode(resProximos.body);
      final List lista = data['events'] ?? [];
      for (var item in lista) {
        partidos.add(Partido.fromJson(item));
      }
    }

    return partidos;
  }

  Future<List>> obtenerJugadores() async {
    final url = Uri.parse('$_baseUrl/lookup_all_players.php?id=$_teamId');
    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final List lista = data['player'] ?? [];
      return lista.cast>();
    }
    return [];
  }
}