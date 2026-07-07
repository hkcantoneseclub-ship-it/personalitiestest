/// A single quiz question. All display text is stored per-language in
/// maps keyed by language code (e.g. 'en', 'zh_TW'). Use [textFor],
/// [optionAFor], [optionBFor] to resolve the right text with an
/// automatic fallback to English if a translation is missing.
class Question {
  final int id;
  final Map<String, String> text;
  final Map<String, String> optionA;
  final Map<String, String> optionB;
  final String dimensionA; // E, S, T, J
  final String dimensionB; // I, N, F, P
  final String emoji;

  Question({
    required this.id,
    required this.text,
    required this.optionA,
    required this.optionB,
    required this.dimensionA,
    required this.dimensionB,
    required this.emoji,
  });

  String textFor(String lang) => text[lang] ?? text['en'] ?? '';
  String optionAFor(String lang) => optionA[lang] ?? optionA['en'] ?? '';
  String optionBFor(String lang) => optionB[lang] ?? optionB['en'] ?? '';
}

class Answer {
  final int questionId;
  final String selectedOption; // 'A' or 'B'
  final String dimension; // E/I, S/N, T/F, or J/P

  Answer({
    required this.questionId,
    required this.selectedOption,
    required this.dimension,
  });

  Map<String, dynamic> toJson() => {
    'questionId': questionId,
    'selectedOption': selectedOption,
    'dimension': dimension,
  };

  factory Answer.fromJson(Map<String, dynamic> json) => Answer(
    questionId: json['questionId'],
    selectedOption: json['selectedOption'],
    dimension: json['dimension'],
  );
}
