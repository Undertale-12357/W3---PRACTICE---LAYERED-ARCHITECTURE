import 'dart:math';
import 'package:uuid/uuid.dart';

var uuid = Uuid();

class Question {
  final String id;
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int points;

  int get_point() => this.points;

  Question(
      { String? id,
      required this.title,
      required this.choices,
      required this.goodChoice,
      this.points = 1}) : id = id ?? uuid.v4();

   Map<String, dynamic> to_json() => {
      'id': id,
      'title': title,
      'choices': choices,
      'goodChoice': goodChoice,
      'points': points,
    };
    static Question from_json(Map<String, dynamic> json) => Question(
      id: json['id'],
      title: json['title'],
      choices: List<String>.from(json['choices']),
      goodChoice: json['goodChoice'],
      points: json['points'],
    );
}

class Answer {
  final String question_id;
  final String answerChoice;

  Answer({required this.question_id, required this.answerChoice});

  Map<String, dynamic> to_json() => {
        'question_id': question_id,
        'answerChoice': answerChoice,
      };

  static Answer from_json(Map<String, dynamic> json) => Answer(
        question_id: json['question_id'],
        answerChoice: json['answerChoice'],
      );

  bool isGood(Quiz quiz) 
  {
    final question = quiz.questions.firstWhere
    (
      (q) => q.id == question_id,
      orElse: () => throw Exception('Question not found for ID: $question_id'),
    );
    return answerChoice == question.goodChoice;
  }
}

class Player {
  final String id;
  String _name;
  int score = 0;
  List<Answer> answers = [];

  Player({String? id, required name, score, answers}) : id = id ?? uuid.v4(), this._name = name;
 
  Map<String, dynamic> to_json() => {
      'id': id,
      'name': name,
      'score': score,
      'answers': answers.map((a) => a.to_json()).toList(),
    };

  static Player from_json(Map<String, dynamic> json) => Player(
      id: json['id'],
      name: json['name'],
      score: json['score'],
      answers: (json['answers'] as List)
          .map((a) => Answer.from_json(a))
          .toList(),
    );

  set name(String enter_name)
  {
    _name = enter_name;
  }

  void add_answer(Answer asnwer) {
    this.answers.add(asnwer);
  }

  String get name => _name;
}

class Quiz {
  List<Question> questions;
  List <Player> players = [];

  Quiz({required this.questions});

  Player? find_player_by_name(String name) {
    for (var p in players) {
      if (p.name.toLowerCase() == name.toLowerCase()) {
        return p;
      }
    }
    return null;
  }

  void add_or_update_player(String name, List<Answer> new_asnwers) {
    var existing = find_player_by_name(name);
    if (existing != null) 
    {
      existing.answers = new_asnwers;
    } 
    else 
    {
      var new_player = Player(name: name);
      new_player.answers = new_asnwers;
      players.add(new_player);
    }
  }

  int getScoreInPercentage(Player player) {
    int totalSCore = 0;
    for (var answer in player.answers) {
      if (answer.isGood(this)) {
        totalSCore++;
      }
    }
    return ((totalSCore / questions.length) * 100).toInt();
  }

  int get_score_in_point(Player player) {
    int total_points = 0;
    for (var answer in player.answers) {
      final question = questions.firstWhere(
      (q) => q.id == answer.question_id,
      orElse: () => throw Exception('Question not found for ID: ${answer.question_id}'),
      );
      if (answer.isGood(this)) {
        total_points += question.points;
      }
    }
    return total_points;
  }
}
