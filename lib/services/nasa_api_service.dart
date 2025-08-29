import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/apod_model.dart';

class NasaApiService {
  final String _apiKey;
  final String _baseUrl = "https://api.nasa.gov/planetary/apod";

  NasaApiService({required String apiKey}) : _apiKey = apiKey;

  Future<ApodModel> fetchPictureOfTheDay() async {
    if (_apiKey.isEmpty || _apiKey == "SUA_CHAVE_API_AQUI") {
      throw Exception("Chave da API da NASA não configurada!");
    }

    final uri = Uri.parse("$_baseUrl?api_key=$_apiKey");

    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return ApodModel.fromMap(data);
      } else {
        throw Exception("Falha ao carregar dados da NASA: ${response.reasonPhrase}");
      }
    } catch (e) {
      throw Exception("Erro de conexão ou ao buscar dados: $e");
    }
  }
}