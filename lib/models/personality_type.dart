import 'package:flutter/material.dart';

/// Represents one of the 16 personality types. All descriptive text
/// fields are stored per-language, keyed by language code (e.g. 'en',
/// 'zh_TW'). Use the `*For(lang)` helper methods to resolve text with
/// automatic fallback to English.
class PersonalityType {
  final String code;
  final Map<String, String> name;
  final String emoji;
  final String imageAsset;
  final Map<String, String> tagline;
  final List<Color> gradientColors;
  final String category; // Analyst, Diplomat, Sentinel, Explorer
  final double globalPercentage;
  final Map<String, List<String>> strengths;
  final Map<String, List<String>> challenges;
  final Map<String, List<String>> traits;
  final Map<String, List<String>> careers;
  final List<String> compatibleTypes;
  final List<String> needsWorkTypes;
  final Map<String, String> description;

  PersonalityType({
    required this.code,
    required this.name,
    required this.emoji,
    this.imageAsset = '',
    required this.tagline,
    required this.gradientColors,
    required this.category,
    required this.globalPercentage,
    required this.strengths,
    required this.challenges,
    required this.traits,
    required this.careers,
    required this.compatibleTypes,
    required this.needsWorkTypes,
    required this.description,
  });

  String nameFor(String lang) => name[lang] ?? name['en'] ?? '';
  String taglineFor(String lang) => tagline[lang] ?? tagline['en'] ?? '';
  String descriptionFor(String lang) =>
      description[lang] ?? description['en'] ?? '';
  List<String> strengthsFor(String lang) =>
      strengths[lang] ?? strengths['en'] ?? const [];
  List<String> challengesFor(String lang) =>
      challenges[lang] ?? challenges['en'] ?? const [];
  List<String> traitsFor(String lang) =>
      traits[lang] ?? traits['en'] ?? const [];
  List<String> careersFor(String lang) =>
      careers[lang] ?? careers['en'] ?? const [];
}

class TestResult {
  final String personalityCode;
  final Map<String, double> dimensions; // E/I, S/N, T/F, J/P percentages
  final DateTime completedAt;

  TestResult({
    required this.personalityCode,
    required this.dimensions,
    required this.completedAt,
  });

  Map<String, dynamic> toJson() => {
    'personalityCode': personalityCode,
    'dimensions': dimensions,
    'completedAt': completedAt.toIso8601String(),
  };

  factory TestResult.fromJson(Map<String, dynamic> json) => TestResult(
    personalityCode: json['personalityCode'],
    dimensions: Map<String, double>.from(json['dimensions']),
    completedAt: DateTime.parse(json['completedAt']),
  );
}
