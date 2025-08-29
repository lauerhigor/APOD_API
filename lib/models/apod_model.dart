class ApodModel {
  final String title;
  final String explanation;
  final String url;
  final String mediaType;

  ApodModel({
    required this.title,
    required this.explanation,
    required this.url,
    required this.mediaType,
  });

  // Factory constructor para criar uma instância a partir de um JSON (Map)
  factory ApodModel.fromMap(Map<String, dynamic> map) {
    return ApodModel(
      title: map['title'] ?? 'Sem Título',
      explanation: map['explanation'] ?? 'Sem explicação.',
      url: map['url'] ?? '',
      mediaType: map['media_type'] ?? '',
    );
  }
}