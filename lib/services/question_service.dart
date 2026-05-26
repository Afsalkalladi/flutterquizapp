import 'dart:convert';
import 'package:flutter/services.dart';

import '../models/question_model.dart';

class QuestionService {
  static Future<List<Question>> loadQuestions() async {
    final String jsonString =
        await rootBundle.loadString('lib/data/questions.json');

    final List<dynamic> jsonData = json.decode(jsonString);

    return jsonData
        .map((question) => Question.fromJson(question))
        .toList();
  }
}