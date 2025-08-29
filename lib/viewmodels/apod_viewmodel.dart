import 'package:flutter/material.dart';
import '../models/apod_model.dart';
import '../services/nasa_api_service.dart';
import '../services/quote_service.dart';

// Enum para representar os possíveis estados da nossa tela
enum ViewState { idle, loading, success, error }

class ApodViewModel extends ChangeNotifier {
  final NasaApiService _nasaApiService;
  final QuoteService _quoteService;

  ApodModel? _apodData;
  ApodModel? get apodData => _apodData;

  String _sunTzuQuote = "";
  String get sunTzuQuote => _sunTzuQuote;

  ViewState _state = ViewState.idle;
  ViewState get state => _state;

  String _errorMessage = "";
  String get errorMessage => _errorMessage;

  ApodViewModel({
    required NasaApiService nasaApiService,
    required QuoteService quoteService,
  })  : _nasaApiService = nasaApiService,
        _quoteService = quoteService {
    fetchData(); // Inicia a busca de dados assim que o ViewModel é criado
  }

  void _setState(ViewState newState) {
    _state = newState;
    notifyListeners(); // Notifica os widgets que estão ouvindo sobre a mudança
  }

  Future<void> fetchData() async {
    _setState(ViewState.loading);
    try {
      final data = await _nasaApiService.fetchPictureOfTheDay();

      // Verifica se o conteúdo é uma imagem antes de continuar
      if (data.mediaType == 'image') {
        _apodData = data;
        _sunTzuQuote = _quoteService.getRandomQuote();
        _setState(ViewState.success);
      } else {
        _errorMessage = "O conteúdo de hoje não é uma imagem (pode ser um vídeo).";
        _setState(ViewState.error);
      }
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }
}