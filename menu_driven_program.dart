import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print('=== Calculator Menu ===');
    print('1. Addition  2. Subtraction');
    print('3. Multiplication  4. Division');
    print('5. Power  6. Exit');
    stdout.write('Choose option: ');

    String? choiceInput = stdin.readLineSync();
    int? choice = int.tryParse(choiceInput ?? '');

    if (choice == null || choice < 1 || choice > 6) {
      print('Invalid choice. Please enter a number between 1 and 6.\n');
      continue;
    }

    if (choice == 6) {
      print('Exit!');
      break;
    }

    stdout.write('Enter two numbers: ');
    String? numbersInput = stdin.readLineSync();
    List<String> numbers = numbersInput?.split(' ') ?? [];

    if (numbers.length != 2) {
      print(
        'Invalid input. Please enter exactly two numbers separated by space.\n',
      );
      continue;
    }

    double? num1 = double.tryParse(numbers[0]);
    double? num2 = double.tryParse(numbers[1]);

    if (num1 == null || num2 == null) {
      print('Invalid numbers. Please enter valid numbers.\n');
      continue;
    }

    double result;
    String operation = '';

    switch (choice) {
      case 1:
        result = num1 + num2;
        operation = '+';
        break;
      case 2:
        result = num1 - num2;
        operation = '-';
        break;
      case 3:
        result = num1 * num2;
        operation = '*';
        break;
      case 4:
        if (num2 == 0) {
          print('Error: Division by zero is not allowed.\n');
          continue;
        }
        result = num1 / num2;
        operation = '/';
        break;
      case 5:
        result = pow(num1, num2).toDouble();
        operation = '^';
        break;
      default:
        print('Unknown error.\n');
        continue;
    }

    print('Result: $num1 $operation $num2 = $result\n');

    print('Press Enter to continue ...');
    stdin.readLineSync();
  }
}
