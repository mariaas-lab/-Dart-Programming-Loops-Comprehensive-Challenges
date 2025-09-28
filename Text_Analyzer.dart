import 'dart:io';

void main() {
  stdout.write('Enter text: ');
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    print('Invalid input.');
    return;
  }

  String text = input.trim();
  int characterCount = text.length;
  List<String> words = text.toLowerCase().split(RegExp(r'\s+'));
  int wordCount = words.length;
  int sentenceCount = RegExp(r'[.!?]').allMatches(text).length;

  Map<String, int> wordFrequency = {};
  for (var word in words) {
    word = word.replaceAll(RegExp(r'[^\w]'), '');
    if (word.isEmpty) continue;
    wordFrequency[word] = (wordFrequency[word] ?? 0) + 1;
  }

  String mostFrequentWord = '';
  int maxWordCount = 0;

  wordFrequency.forEach((word, count) {
    if (count > maxWordCount) {
      mostFrequentWord = word;
      maxWordCount = count;
    }
  });

  int vowels = 0;
  int consonants = 0;
  for (var char in text.toLowerCase().runes) {
    String c = String.fromCharCode(char);
    if (RegExp(r'[aeiou]').hasMatch(c))
      vowels++;
    else if (RegExp(r'[a-z]').hasMatch(c))
      consonants++;
  }

  int uniqueWords = wordFrequency.length;

  print('\nAnalysis Results:');
  print('Characters : $characterCount (including spaces)');
  print('Words : $wordCount');
  print('Sentences : $sentenceCount');
  print(
    'Most frequent word : "$mostFrequentWord" (appears $maxWordCount times)',
  );
  print('Vowels : $vowels , Consonants : $consonants');
  print('Unique words : $uniqueWords');
}
