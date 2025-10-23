import 'domain/quiz.dart';
import 'ui/quiz_console.dart';
import 'data/quiz_file_provider.dart';

void main() async {
  final dataManager = Quiz_data_manager();

  List<Question> questions = await dataManager.load_questions();
  if (questions.isEmpty) {
    questions = [
      Question(
          title: 'Capital of France?',
          choices: ['Paris', 'Rome', 'Berlin'],
          goodChoice: 'Paris',
          points: 2),
      Question(
          title: '5 + 5 = ?',
          choices: ['9', '10', '11'],
          goodChoice: '10',
          points: 1),
    ];
    await dataManager.save_questions(questions);
  }

  final quiz = Quiz(questions: questions);

  quiz.players = await dataManager.load_players();

  final console = QuizConsole(quiz: quiz);
  console.startQuiz();

  await dataManager.save_players(quiz.players);
}
