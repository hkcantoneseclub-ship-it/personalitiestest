import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/question.dart';
import '../models/personality_type.dart';
import '../data/questions_data.dart';

class TestProvider extends ChangeNotifier {
  List<Answer> _answers = [];
  int _currentQuestionIndex = 0;
  TestResult? _latestResult;
  List<TestResult> _testHistory = [];

  List<Answer> get answers => _answers;
  int get currentQuestionIndex => _currentQuestionIndex;
  int get totalQuestions => QuestionsData.getAllQuestions().length;
  double get progress => _currentQuestionIndex / totalQuestions;
  TestResult? get latestResult => _latestResult;
  List<TestResult> get testHistory => _testHistory;

  Question get currentQuestion {
    final questions = QuestionsData.getAllQuestions();
    final safeIndex = _currentQuestionIndex.clamp(0, questions.length - 1);
    return questions[safeIndex];
  }

  bool get isTestComplete => _currentQuestionIndex >= totalQuestions;

  TestProvider() {
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();

    // Load current test progress
    final answersJson = prefs.getString('current_answers');
    if (answersJson != null) {
      try {
        final List<dynamic> decoded = json.decode(answersJson);
        final loadedAnswers = decoded.map((a) => Answer.fromJson(a)).toList();

        // Guard against stale/invalid progress data (e.g. left over from a
        // previous question set with a different total, or a fully
        // completed test that was never cleared). Only resume a genuinely
        // in-progress test; otherwise start fresh.
        if (loadedAnswers.isNotEmpty && loadedAnswers.length < totalQuestions) {
          _answers = loadedAnswers;
          _currentQuestionIndex = _answers.length;
        } else {
          await prefs.remove('current_answers');
          _answers = [];
          _currentQuestionIndex = 0;
        }
      } catch (_) {
        // Corrupted data - clear it and start fresh.
        await prefs.remove('current_answers');
        _answers = [];
        _currentQuestionIndex = 0;
      }
    }

    // Load test history
    final historyJson = prefs.getString('test_history');
    if (historyJson != null) {
      final List<dynamic> decoded = json.decode(historyJson);
      _testHistory = decoded.map((r) => TestResult.fromJson(r)).toList();
      if (_testHistory.isNotEmpty) {
        _latestResult = _testHistory.last;
      }
    }

    notifyListeners();
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final answersJson = json.encode(_answers.map((a) => a.toJson()).toList());
    await prefs.setString('current_answers', answersJson);
  }

  Future<void> _saveTestHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = json.encode(
      _testHistory.map((r) => r.toJson()).toList(),
    );
    await prefs.setString('test_history', historyJson);
  }

  void answerQuestion(String option) {
    if (_currentQuestionIndex >= totalQuestions) return;

    final question = currentQuestion;
    final dimension = option == 'A' ? question.dimensionA : question.dimensionB;

    final answer = Answer(
      questionId: question.id,
      selectedOption: option,
      dimension: dimension,
    );

    _answers.add(answer);
    _currentQuestionIndex++;

    _saveProgress();
    notifyListeners();
  }

  void previousQuestion() {
    if (_currentQuestionIndex > 0) {
      _currentQuestionIndex--;
      if (_answers.isNotEmpty) {
        _answers.removeLast();
      }
      _saveProgress();
      notifyListeners();
    }
  }

  TestResult calculateResult() {
    Map<String, int> dimensionScores = {
      'E': 0,
      'I': 0,
      'S': 0,
      'N': 0,
      'T': 0,
      'F': 0,
      'J': 0,
      'P': 0,
    };

    for (var answer in _answers) {
      dimensionScores[answer.dimension] =
          (dimensionScores[answer.dimension] ?? 0) + 1;
    }

    // Calculate percentages (each dimension has 15 questions)
    final ei = (dimensionScores['E']! / 15 * 100).round().toDouble();
    final sn = (dimensionScores['S']! / 15 * 100).round().toDouble();
    final tf = (dimensionScores['T']! / 15 * 100).round().toDouble();
    final jp = (dimensionScores['J']! / 15 * 100).round().toDouble();

    // Determine personality code
    String code = '';
    code += ei >= 50 ? 'E' : 'I';
    code += sn >= 50 ? 'S' : 'N';
    code += tf >= 50 ? 'T' : 'F';
    code += jp >= 50 ? 'J' : 'P';

    final result = TestResult(
      personalityCode: code,
      dimensions: {'E/I': ei, 'S/N': sn, 'T/F': tf, 'J/P': jp},
      completedAt: DateTime.now(),
    );

    _latestResult = result;
    _testHistory.add(result);
    _saveTestHistory();

    return result;
  }

  Future<void> resetTest() async {
    _answers = [];
    _currentQuestionIndex = 0;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_answers');

    notifyListeners();
  }

  Future<void> clearHistory() async {
    _testHistory = [];
    _latestResult = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('test_history');

    notifyListeners();
  }
}
