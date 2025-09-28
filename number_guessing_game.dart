import 'dart:io';
import 'dart:math';

void main() {
  var rng = Random();
  String playAgain = 'y';

  print('=== Number Guessing Game ===');

  while (playAgain.toLowerCase() == 'y') {
    int numberToGuess = rng.nextInt(100) + 1;
    int attempts = 0;
    print("I'm thinking of a number between 1 - 100");

    while (true) {
      stdout.write('Guess: ');
      String? input = stdin.readLineSync();
      if (input == null) {
        print('Invalid input. Please enter a number.');
        continue;
      }

      int? guess = int.tryParse(input);
      if (guess == null || guess < 1 || guess > 100) {
        print('Please enter a valid number between 1 and 100.');
        continue;
      }

      attempts++;

      if (guess > numberToGuess) {
        print('Too high! Try again.');
      } else if (guess < numberToGuess) {
        print('Too low! Try again.');
      } else {
        print('Correct! You got it in $attempts attempts.');
        break;
      }
    }

    stdout.write('Play again? (y/n): ');
    String? again = stdin.readLineSync();
    if (again == null || (again.toLowerCase() != 'y')) {
      playAgain = 'n';
    }
  }

  print('Thanks for playing!');
}
