import 'package:flutter_test/flutter_test.dart';
import 'package:paceora/data/companion.dart';

void main() {
  test('Pace için metin aynen kalır', () {
    expect(Companion.pace.say("Pace'in dolabı"), "Pace'in dolabı");
  });

  test('Paci: ad ve Türkçe ekler uyar, Paceora dokunulmaz', () {
    const c = Companion.paci;
    expect(c.say("Pace'in dolabı"), "Paci'nin dolabı");
    expect(c.say("Pace'in dolabını aç"), "Paci'nin dolabını aç");
    expect(c.say("Pace'e söyle"), "Paci'ye söyle");
    expect(c.say("Pace'i giydir"), "Paci'yi giydir");
    expect(c.say("Pace'le çalış"), "Paci'yle çalış");
    expect(c.say("Pace'den bir ipucu"), "Paci'den bir ipucu");
    expect(c.say('Merhaba, ben Pace!'), 'Merhaba, ben Paci!');
    expect(c.say('Pace diyor ki: selam'), 'Paci diyor ki: selam');
    expect(c.say('Paceora: Pace hazır'), 'Paceora: Paci hazır');
    expect(c.say('Pace’in yeri'), 'Paci’nin yeri');
  });
}
