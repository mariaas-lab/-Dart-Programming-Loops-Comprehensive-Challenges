import 'dart:io';

void main() {
  List<int> numbers = [];

  print('Enter numbers (0 to stop):');
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print('No input provided.');
    return;
  }

  List<String> inputs = input.trim().split(RegExp(r'\s+'));

  for (String strNum in inputs) {
    int? num = int.tryParse(strNum);
    if (num == null) {
      print('Invalid input: $strNum is not a number.');
      return;
    }
    if (num == 0) break;
    numbers.add(num);
  }

  if (numbers.isEmpty) {
    print('No numbers entered.');
    return;
  }

  int sum = 0;
  int maxNum = numbers[0];
  int minNum = numbers[0];
  int evenCount = 0;
  int oddCount = 0;

  for (int num in numbers) {
    sum += num;
    if (num > maxNum) maxNum = num;
    if (num < minNum) minNum = num;
    if (num % 2 == 0) {
      evenCount++;
    } else {
      oddCount++;
    }
  }

  int count = numbers.length;
  double average = sum / count;

  print('\nAnalysis Results:');
  print('Count : $count numbers');
  print('Sum : $sum');
  print('Average : ${average.toStringAsFixed(1)}');
  print('Maximum : $maxNum');
  print('Minimum : $minNum');
  print('Even numbers : $evenCount');
  print('Odd numbers : $oddCount');
}
