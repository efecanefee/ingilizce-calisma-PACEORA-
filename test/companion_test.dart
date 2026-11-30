import 'package:flutter_test/flutter_test.dart';
import 'package:paceora/data/companion.dart';

void main() {
  test('Pace için metin aynen kalır', () {
    expect(Companion.pace.say("Pace'in dolabı"), "Pace'in dolabı");
  });

  test('Pia: ad ve Türkçe ekler uyar, Paceora dokunulmaz', () {
    const c = Companion.paci;
    expect(c.say("Pace'in dolabı"), "Pia'nın dolabı");
    expect(c.say("Pace'in dolabını aç"), "Pia'nın dolabını aç");
    expect(c.say("Pace'e söyle"), "Pia'ya söyle");
    expect(c.say("Pace'i giydir"), "Pia'yı giydir");
    expect(c.say("Pace'le çalış"), "Pia'yla çalış");
    expect(c.say("Pace'li kutlama"), "Pia'lı kutlama");
    expect(c.say("Pace'den bir ipucu"), "Pia'dan bir ipucu");
    expect(c.say("Pace'de kalsın"), "Pia'da kalsın");
    expect(c.say("Pace'te dur"), "Pia'da dur");
    expect(c.say('Merhaba, ben Pace!'), 'Merhaba, ben Pia!');
    expect(c.say('Pace diyor ki: selam'), 'Pia diyor ki: selam');
    expect(c.say('Paceora: Pace hazır'), 'Paceora: Pia hazır');
    expect(c.say('Pace’in yeri'), 'Pia’nın yeri');
    // Pace'in kendi metinleri değişmez.
    expect(Companion.pace.say("Pace'in dolabı"), "Pace'in dolabı");
  });
}
