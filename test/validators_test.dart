import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/config.dart';
import 'package:quiz_w6_reading_log/validators.dart';

void main() {
  test('title validation trims whitespace and enforces the minimum length', () {
    final validTitle = List.filled(minTitle, 'x').join();
    final shortTitle = List.filled(minTitle - 1, 'x').join();
    expect(validateTitle(' $validTitle '), isNull);
    expect(validateTitle(shortTitle), isNotNull);
    expect(validateTitle('   '), isNotNull);
  });

  test('pages validation accepts only integers within the configured range', () {
    expect(validatePages('1'), isNull);
    expect(validatePages('$maxPages'), isNull);
    expect(validatePages('0'), isNotNull);
    expect(validatePages('${maxPages + 1}'), isNotNull);
    expect(validatePages('1.5'), isNotNull);
  });
}
