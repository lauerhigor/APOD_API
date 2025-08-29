import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/nasa_api_service.dart';
import 'services/quote_service.dart';
import 'viewmodels/apod_viewmodel.dart';
import 'views/apod_view.dart';

void main() {
  // IMPORTANTE: Cole sua chave de API da NASA aqui!
  const nasaApiKey = "WBpCabiWQkRfFcjKSzC4pt0adImHY3I5oAOYQJ3o";

  runApp(const MyApp(apiKey: nasaApiKey));
}

class MyApp extends StatelessWidget {
  final String apiKey;
  const MyApp({super.key, required this.apiKey});

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider é a raiz da nossa aplicação.
    // Ele cria o ViewModel e o disponibiliza para todos os widgets filhos (neste caso, ApodView).
    return ChangeNotifierProvider(
      create: (context) => ApodViewModel(
        nasaApiService: NasaApiService(apiKey: apiKey),
        quoteService: QuoteService(),
      ),
      child: MaterialApp(
        title: 'APOD Kawaii',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.pink,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const ApodView(),
      ),
    );
  }
}