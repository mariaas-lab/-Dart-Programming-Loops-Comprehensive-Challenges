import 'dart:io';

void main() {
  print('Enter range (start end): ');
  List<String> inputs = stdin.readLineSync()!.trim().split(' ');

  if (inputs.length != 2) {
    print('Invalid input. Please enter two numbers.');
    return;
  }

  int start = int.parse(inputs[0]);
  int end = int.parse(inputs[1]);

  if (start > end) {
    int temp = start;
    start = end;
    end = temp;
  }

  List<int> primes = [];

  for (int num = start; num <= end; num++) {
    if (isPrime(num)) {
      primes.add(num);
    }
  }

  print('Prime numbers between $start and $end:');

  if (primes.isEmpty) {
    print('No prime numbers found in the given range.');
    return;
  }

  for (int i = 0; i < primes.length; i++) {
    if (i == primes.length - 1) {
      print('${primes[i]}');
    } else {
      stdout.write('${primes[i]} , ');
    }
  }

  print('Total prime numbers found : ${primes.length}');
  print('Largest prime in range : ${primes.last}');
}

bool isPrime(int n) {
  if (n < 2) return false;
  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      return false;
    }
  }
  return true;
}
