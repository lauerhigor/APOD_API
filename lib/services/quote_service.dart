import 'dart:math';

class QuoteService {
  final _quotes = [
    "A suprema arte da guerra é derrotar o inimigo sem lutar.",
    "As oportunidades multiplicam-se à medida que são agarradas.",
    "Se você conhece o inimigo e conhece a si mesmo, não precisa temer o resultado de cem batalhas.",
    "No meio do caos, há também oportunidade.",
    "Um líder lidera pelo exemplo, não pela força."
  ];

  String getRandomQuote() {
    final random = Random();
    return _quotes[random.nextInt(_quotes.length)];
  }
}