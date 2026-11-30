import 'package:flutter_test/flutter_test.dart';
import 'package:paceora/data/companion.dart';
import 'package:paceora/data/name_guess.dart';

void main() {
  test('yaygın adlardan öneri; ilk ad ve Türkçe büyük harf', () {
    expect(guessCompanion('Zeynep'), Companion.paci);
    expect(guessCompanion('  ELİF Nur '), Companion.paci);
    expect(guessCompanion('IŞIL'), Companion.paci);
    expect(guessCompanion('Yağız'), Companion.pace);
    expect(guessCompanion('mehmet ali'), Companion.pace);
  });

  test('iki cinste kullanılan ya da bilinmeyen adlarda öneri yok', () {
    expect(guessCompanion('Deniz'), isNull);
    expect(guessCompanion('Umut'), isNull);
    expect(guessCompanion('Xyzzy'), isNull);
    expect(guessCompanion('A'), isNull);
    expect(guessCompanion(''), isNull);
  });
}
