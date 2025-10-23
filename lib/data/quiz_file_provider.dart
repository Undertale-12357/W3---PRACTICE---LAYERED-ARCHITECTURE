import 'dart:convert';
import 'dart:io';
import '../domain/quiz.dart';

class Quiz_data_manager {
  final String question_file;
  final String player_file;

  Quiz_data_manager({this.question_file = 'questions.json', this.player_file = 'players.json'});

  Future<void> save_questions(List<Question> questions) async 
  {
    final file = File(question_file);
    final data = questions.map((q) => q.to_json()).toList();
    await file.writeAsString(jsonEncode(data));
  }

  Future<List<Question>> load_questions() async 
  {
    final file = File(question_file);
    if (!await file.exists()) return [];
    final data = jsonDecode(await file.readAsString());
    return (data as List).map((q) => Question.from_json(q)).toList();
  }

  Future<void> save_players(List<Player> players) async 
  {
    final file = File(player_file);
    final data = players.map((p) => p.to_json()).toList();
    await file.writeAsString(jsonEncode(data));
  }

  Future<List<Player>> load_players() async 
  {
    final file = File(player_file);
    if (!await file.exists()) return [];
    final data = jsonDecode(await file.readAsString());
    return (data as List).map((p) => Player.from_json(p)).toList();
  }
}
