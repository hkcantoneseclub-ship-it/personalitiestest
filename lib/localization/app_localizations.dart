import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/locale_provider.dart';

/// Metadata for a selectable language in the Language Select screen.
class LanguageOption {
  final String code;
  final String nativeName;
  final String flag;
  const LanguageOption(this.code, this.nativeName, this.flag);
}

/// The list of languages the app can be switched to.
/// English and Traditional Chinese have full content translation
/// (quiz questions + personality types). Other languages currently
/// have full UI translation with content gracefully falling back to
/// English while more translations are added.
const List<LanguageOption> kSupportedLanguages = [
  LanguageOption('zh_TW', '繁體中文', '🇹🇼'),
  LanguageOption('en', 'English', '🇺🇸'),
  LanguageOption('zh_CN', '简体中文', '🇨🇳'),
  LanguageOption('ja', '日本語', '🇯🇵'),
  LanguageOption('ko', '한국어', '🇰🇷'),
  LanguageOption('es', 'Español', '🇪🇸'),
];

/// Lightweight, dependency-free localization catalog.
///
/// Every UI string used across the app lives in [_strings], keyed by a
/// short identifier, then by language code. Lookups automatically fall
/// back to English if a translation for the current language is
/// missing, so new languages can be added incrementally without
/// breaking the UI.
class AppLocalizations {
  AppLocalizations._();

  static const String fallbackLang = 'en';

  static String t(String key, String lang) {
    final entry = _strings[key];
    if (entry == null) return key;
    return entry[lang] ?? entry[fallbackLang] ?? key;
  }

  /// Formats "You share this type with X% of the world" for the result screen.
  static String shareWithWorld(String lang, double percentage) {
    final template = t('share_with_world', lang);
    return template.replaceAll('{p}', percentage.toString());
  }

  /// Formats "X% of population" used on the type detail hero header.
  static String ofPopulation(String lang, double percentage) {
    final template = t('of_population', lang);
    return template.replaceAll('{p}', percentage.toString());
  }

  static const Map<String, Map<String, String>> _strings = {
    // ---------------------------------------------------------------
    // Language select screen
    // ---------------------------------------------------------------
    'language_select_title': {
      'en': '🌎 Choose Your Language',
      'zh_TW': '🌎 選擇你的語言',
      'zh_CN': '🌎 选择你的语言',
      'ja': '🌎 言語を選んでください',
      'ko': '🌎 언어를 선택하세요',
      'es': '🌎 Elige tu idioma',
    },
    'language_select_subtitle': {
      'en': 'Pick a language to start your journey ✨',
      'zh_TW': '選一個語言，開始你的探索之旅吧 ✨',
      'zh_CN': '选一个语言，开始你的探索之旅吧 ✨',
      'ja': '言語を選んで、あなたの旅を始めよう ✨',
      'ko': '언어를 선택하고 여정을 시작해요 ✨',
      'es': 'Elige un idioma para comenzar tu viaje ✨',
    },
    'continue_button': {
      'en': 'Continue 🚀',
      'zh_TW': '繼續 🚀',
      'zh_CN': '继续 🚀',
      'ja': '次へ 🚀',
      'ko': '계속하기 🚀',
      'es': 'Continuar 🚀',
    },

    // ---------------------------------------------------------------
    // Welcome screen
    // ---------------------------------------------------------------
    'welcome_title': {
      'en': '✨ Personality Quest',
      'zh_TW': '✨ 16型人格測試',
      'zh_CN': '✨ 16型人格测试',
      'ja': '✨ 性格クエスト',
      'ko': '✨ 성격 퀘스트',
      'es': '✨ Personality Quest',
    },
    'welcome_subtitle1': {
      'en': 'Discover the Real You',
      'zh_TW': '探索最真實的自己',
      'zh_CN': '探索最真实的自己',
      'ja': '本当の自分を見つけよう',
      'ko': '진짜 나를 발견하세요',
      'es': 'Descubre quién eres',
    },
    'welcome_subtitle2': {
      'en': 'A fun quiz for your unique personality type 🎈',
      'zh_TW': '一個超有趣的人格測驗，找到屬於你的類型 🎈',
      'zh_CN': '一个超有趣的人格测验，找到属于你的类型 🎈',
      'ja': 'あなただけの性格タイプを見つける楽しいクイズ 🎈',
      'ko': '나만의 성격 유형을 찾는 재미있는 퀴즈 🎈',
      'es': 'Un test divertido para tu tipo de personalidad 🎈',
    },
    'start_test': {
      'en': '🚀 Start the Quiz',
      'zh_TW': '🚀 開始測驗',
      'zh_CN': '🚀 开始测验',
      'ja': '🚀 クイズを始める',
      'ko': '🚀 퀴즈 시작하기',
      'es': '🚀 Comenzar el test',
    },
    'view_all_types': {
      'en': '🧑‍🤝‍🧑 View All Types',
      'zh_TW': '🧑‍🤝‍🧑 查看所有類型',
      'zh_CN': '🧑‍🤝‍🧑 查看所有类型',
      'ja': '🧑‍🤝‍🧑 タイプ一覧を見る',
      'ko': '🧑‍🤝‍🧑 모든 유형 보기',
      'es': '🧑‍🤝‍🧑 Ver todos los tipos',
    },
    'view_previous_result': {
      'en': 'Your last result',
      'zh_TW': '你上次的測驗結果',
      'zh_CN': '你上次的测验结果',
      'ja': '前回の結果',
      'ko': '이전 결과',
      'es': 'Tu último resultado',
    },
    'change_language': {
      'en': 'Language',
      'zh_TW': '語言',
      'zh_CN': '语言',
      'ja': '言語',
      'ko': '언어',
      'es': 'Idioma',
    },

    // ---------------------------------------------------------------
    // Test / Quiz screen
    // ---------------------------------------------------------------
    'percent_complete': {
      'en': 'Complete',
      'zh_TW': '完成',
      'zh_CN': '完成',
      'ja': '完了',
      'ko': '완료',
      'es': 'Completado',
    },
    'previous': {
      'en': '⬅️ Previous',
      'zh_TW': '⬅️ 上一題',
      'zh_CN': '⬅️ 上一题',
      'ja': '⬅️ 前へ',
      'ko': '⬅️ 이전',
      'es': '⬅️ Anterior',
    },
    'skip': {
      'en': 'Skip ⏭️',
      'zh_TW': '跳過 ⏭️',
      'zh_CN': '跳过 ⏭️',
      'ja': 'スキップ ⏭️',
      'ko': '건너뛰기 ⏭️',
      'es': 'Saltar ⏭️',
    },

    // ---------------------------------------------------------------
    // Result screen
    // ---------------------------------------------------------------
    'test_complete': {
      'en': '🎉 You Did It!',
      'zh_TW': '🎉 測驗完成！',
      'zh_CN': '🎉 测验完成！',
      'ja': '🎉 完成しました！',
      'ko': '🎉 완료했어요!',
      'es': '🎉 ¡Lo lograste!',
    },
    'share_with_world': {
      'en': 'You share this type with {p}% of the world 🌍',
      'zh_TW': '全世界有 {p}% 的人跟你是同一個類型 🌍',
      'zh_CN': '全世界有 {p}% 的人跟你是同一个类型 🌍',
      'ja': '世界の {p}% の人があなたと同じタイプです 🌍',
      'ko': '전 세계 {p}%의 사람들이 당신과 같은 유형이에요 🌍',
      'es': 'Compartes este tipo con el {p}% del mundo 🌍',
    },
    'core_dimensions': {
      'en': '📊 Core Dimensions',
      'zh_TW': '📊 核心維度',
      'zh_CN': '📊 核心维度',
      'ja': '📊 コアディメンション',
      'ko': '📊 핵심 차원',
      'es': '📊 Dimensiones clave',
    },
    'key_traits': {
      'en': '✨ Key Traits',
      'zh_TW': '✨ 關鍵特質',
      'zh_CN': '✨ 关键特质',
      'ja': '✨ 主な特徴',
      'ko': '✨ 주요 특징',
      'es': '✨ Rasgos clave',
    },
    'strengths': {
      'en': 'Strengths',
      'zh_TW': '優勢',
      'zh_CN': '优势',
      'ja': '強み',
      'ko': '강점',
      'es': 'Fortalezas',
    },
    'challenges': {
      'en': 'Challenges',
      'zh_TW': '挑戰',
      'zh_CN': '挑战',
      'ja': '課題',
      'ko': '과제',
      'es': 'Desafíos',
    },
    'career_recommendations': {
      'en': '💼 Career Ideas',
      'zh_TW': '💼 職涯建議',
      'zh_CN': '💼 职业建议',
      'ja': '💼 おすすめの仕事',
      'ko': '💼 추천 직업',
      'es': '💼 Ideas de carrera',
    },
    'relationships': {
      'en': '🤝 Relationships',
      'zh_TW': '🤝 人際關係',
      'zh_CN': '🤝 人际关系',
      'ja': '🤝 相性',
      'ko': '🤝 관계',
      'es': '🤝 Relaciones',
    },
    'best_matches': {
      'en': 'Best Matches 💕',
      'zh_TW': '最佳配對 💕',
      'zh_CN': '最佳配对 💕',
      'ja': 'ベストマッチ 💕',
      'ko': '베스트 매치 💕',
      'es': 'Mejores coincidencias 💕',
    },
    'needs_work': {
      'en': 'Needs a Little Work ⚡',
      'zh_TW': '需要磨合 ⚡',
      'zh_CN': '需要磨合 ⚡',
      'ja': 'ひと工夫必要 ⚡',
      'ko': '조율이 필요해요 ⚡',
      'es': 'Necesita esfuerzo ⚡',
    },
    'about_your_type': {
      'en': '📖 About Your Type',
      'zh_TW': '📖 關於你的類型',
      'zh_CN': '📖 关于你的类型',
      'ja': '📖 あなたのタイプについて',
      'ko': '📖 당신의 유형에 대해',
      'es': '📖 Sobre tu tipo',
    },
    'take_test_again': {
      'en': '🔄 Take the Quiz Again',
      'zh_TW': '🔄 再測一次',
      'zh_CN': '🔄 再测一次',
      'ja': '🔄 もう一度受ける',
      'ko': '🔄 다시 테스트하기',
      'es': '🔄 Repetir el test',
    },
    'back_to_home': {
      'en': '🏠 Back to Home',
      'zh_TW': '🏠 回首頁',
      'zh_CN': '🏠 回首页',
      'ja': '🏠 ホームに戻る',
      'ko': '🏠 홈으로',
      'es': '🏠 Volver al inicio',
    },

    // ---------------------------------------------------------------
    // Types library screen
    // ---------------------------------------------------------------
    'types_library_title': {
      'en': '🌈 16 Personality Types',
      'zh_TW': '🌈 16種人格類型',
      'zh_CN': '🌈 16种人格类型',
      'ja': '🌈 16の性格タイプ',
      'ko': '🌈 16가지 성격 유형',
      'es': '🌈 16 tipos de personalidad',
    },
    'category_analyst_title': {
      'en': 'Analysts (NT)',
      'zh_TW': '分析家 (NT)',
      'zh_CN': '分析家 (NT)',
      'ja': 'アナリスト (NT)',
      'ko': '분석가 (NT)',
      'es': 'Analistas (NT)',
    },
    'category_analyst_desc': {
      'en': '🧠 Strategic and logical thinkers',
      'zh_TW': '🧠 富有策略又擅長邏輯思考',
      'zh_CN': '🧠 富有策略又擅长逻辑思考',
      'ja': '🧠 戦略的で論理的な思考者',
      'ko': '🧠 전략적이고 논리적인 사고를 가진 사람들',
      'es': '🧠 Pensadores estratégicos y lógicos',
    },
    'category_diplomat_title': {
      'en': 'Diplomats (NF)',
      'zh_TW': '外交家 (NF)',
      'zh_CN': '外交家 (NF)',
      'ja': 'ディプロマット (NF)',
      'ko': '외교관 (NF)',
      'es': 'Diplomáticos (NF)',
    },
    'category_diplomat_desc': {
      'en': '❤️ Empathetic and idealistic',
      'zh_TW': '❤️ 富有同理心又充滿理想',
      'zh_CN': '❤️ 富有同理心又充满理想',
      'ja': '❤️ 共感力があり理想主義的',
      'ko': '❤️ 공감 능력이 뛰어나고 이상주의적인',
      'es': '❤️ Empáticos e idealistas',
    },
    'category_sentinel_title': {
      'en': 'Sentinels (SJ)',
      'zh_TW': '守護者 (SJ)',
      'zh_CN': '守护者 (SJ)',
      'ja': 'センチネル (SJ)',
      'ko': '수호자 (SJ)',
      'es': 'Centinelas (SJ)',
    },
    'category_sentinel_desc': {
      'en': '🛡️ Practical and organized',
      'zh_TW': '🛡️ 務實又有條理',
      'zh_CN': '🛡️ 务实又有条理',
      'ja': '🛡️ 実用的で組織的',
      'ko': '🛡️ 실용적이고 체계적인',
      'es': '🛡️ Prácticos y organizados',
    },
    'category_explorer_title': {
      'en': 'Explorers (SP)',
      'zh_TW': '探險家 (SP)',
      'zh_CN': '探险家 (SP)',
      'ja': 'エクスプローラー (SP)',
      'ko': '탐험가 (SP)',
      'es': 'Exploradores (SP)',
    },
    'category_explorer_desc': {
      'en': '🎨 Spontaneous and adaptable',
      'zh_TW': '🎨 隨性又能隨機應變',
      'zh_CN': '🎨 随性又能随机应变',
      'ja': '🎨 自発的で適応力が高い',
      'ko': '🎨 즉흥적이고 적응력이 뛰어난',
      'es': '🎨 Espontáneos y adaptables',
    },

    // ---------------------------------------------------------------
    // Type detail screen
    // ---------------------------------------------------------------
    'of_population': {
      'en': '{p}% of population 🌍',
      'zh_TW': '全球 {p}% 的人口 🌍',
      'zh_CN': '全球 {p}% 的人口 🌍',
      'ja': '人口の {p}% 🌍',
      'ko': '인구의 {p}% 🌍',
      'es': '{p}% de la población 🌍',
    },
    'overview': {
      'en': '📖 Overview',
      'zh_TW': '📖 總覽',
      'zh_CN': '📖 总览',
      'ja': '📖 概要',
      'ko': '📖 개요',
      'es': '📖 Resumen',
    },
    'ideal_career_paths': {
      'en': '💼 Ideal Career Paths',
      'zh_TW': '💼 理想職涯方向',
      'zh_CN': '💼 理想职业方向',
      'ja': '💼 おすすめのキャリア',
      'ko': '💼 이상적인 진로',
      'es': '💼 Carreras ideales',
    },
    'relationship_compatibility': {
      'en': '🤝 Relationship Compatibility',
      'zh_TW': '🤝 關係適配度',
      'zh_CN': '🤝 关系适配度',
      'ja': '🤝 相性の良さ',
      'ko': '🤝 관계 호환성',
      'es': '🤝 Compatibilidad',
    },

    // ---------------------------------------------------------------
    // Dimension labels (radar chart + result bars)
    // ---------------------------------------------------------------
    'dim_e': {
      'en': 'Extroverted',
      'zh_TW': '外向',
      'zh_CN': '外向',
      'ja': '外向的',
      'ko': '외향형',
      'es': 'Extrovertido',
    },
    'dim_i': {
      'en': 'Introverted',
      'zh_TW': '內向',
      'zh_CN': '内向',
      'ja': '内向的',
      'ko': '내향형',
      'es': 'Introvertido',
    },
    'dim_s': {
      'en': 'Sensing',
      'zh_TW': '實感',
      'zh_CN': '实感',
      'ja': '感覚',
      'ko': '감각형',
      'es': 'Sensorial',
    },
    'dim_n': {
      'en': 'Intuitive',
      'zh_TW': '直覺',
      'zh_CN': '直觉',
      'ja': '直感',
      'ko': '직관형',
      'es': 'Intuitivo',
    },
    'dim_t': {
      'en': 'Thinking',
      'zh_TW': '思考',
      'zh_CN': '思考',
      'ja': '思考',
      'ko': '사고형',
      'es': 'Pensamiento',
    },
    'dim_f': {
      'en': 'Feeling',
      'zh_TW': '情感',
      'zh_CN': '情感',
      'ja': '感情',
      'ko': '감정형',
      'es': 'Sentimiento',
    },
    'dim_j': {
      'en': 'Judging',
      'zh_TW': '判斷',
      'zh_CN': '判断',
      'ja': '判断',
      'ko': '판단형',
      'es': 'Juicio',
    },
    'dim_p': {
      'en': 'Perceiving',
      'zh_TW': '感知',
      'zh_CN': '感知',
      'ja': '知覚',
      'ko': '인식형',
      'es': 'Percepción',
    },
  };
}

/// Convenience extension so screens can call `context.tr('key')`
/// and `context.lang` to read the active language code.
extension BuildContextLocalization on BuildContext {
  String tr(String key) {
    final lang = Provider.of<LocaleProvider>(this).languageCode;
    return AppLocalizations.t(key, lang);
  }

  String get lang => Provider.of<LocaleProvider>(this).languageCode;
}
