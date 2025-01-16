class TranslateInformation {
  final String en;
  final String es;

  const TranslateInformation({required this.en, required this.es});

  factory TranslateInformation.fromMap(Map<String, dynamic>? json) =>
      TranslateInformation(en: json?['EN'] ?? '', es: json?['ES'] ?? '');
}
