import 'dart:io';

import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;

  QuizConsole({required this.quiz});

  void clear_console() {
  print('\x1B[2J\x1B[0;0H');
  }

  void wait_for_key() {
    stdout.write("\nPress Enter to continue...");
    stdin.readLineSync(); 
  }

  void final_result()
  {
    print("\n===== Result =====\n");
    for (var p in quiz.players)
    {
      print("Player: ${p.name}            Score: ${p.score}");
    }
  }

  void startQuiz() {

    print('--- Welcome to the Quiz ---\n');
    stdout.write("Enter you name: ");
    String? name = stdin.readLineSync();
    
    while (name != null && name.isNotEmpty)
    {
        
      Player player = Player(name: name, score: 0, answers: []);
      

      for (var question in quiz.questions) {
        print('Question: ${question.title} - (${question.points} points)');
        print('Choices: ${question.choices}');
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        if (userInput != null && userInput.isNotEmpty) {
          Answer answer = Answer(question_id: question.id, answerChoice: userInput);
          player.add_answer(answer);
        } else {
          print('No answer entered. Skipping question.');
        }

        print('');
      }
      quiz.add_or_update_player(player.name, player.answers);

      var existingPlayer = quiz.find_player_by_name(player.name);
      if (existingPlayer != null) {
        existingPlayer.score = quiz.get_score_in_point(existingPlayer);
        int scorePercent = quiz.getScoreInPercentage(existingPlayer);

        print('--- Quiz Finished ---');
        print('Your score in percentage: $scorePercent %');
        print('Your score in points: ${existingPlayer.score} points\n');
      }
      
      wait_for_key();
      clear_console();

      print('--- Welcome to the Quiz ---\n');
      stdout.write("Enter you name: ");
      name = stdin.readLineSync();
    }

    final_result();
  }
}
 