# ColorPulse

ColorPulse, reflekslerinizi ve hafızanızı aynı anda zorlayan hızlı tempolu bir SwiftUI bulmaca oyunudur. Amaç, vurgulanan hedef karoları olabildiğince hızlı şekilde açmak, kombolar yaparak yüksek skor toplamaktır.

## Özellikler
- SwiftUI ile yazılmış modern arayüz
- Seviye bazlı hızlanan ritim ve bonus karolar
- Kombo sistemi, kalp/life ve geri sayım mekanikleri
- Duraklatma, tekrar başlatma ve oyun sonu panelleri
- Ses çalabilmek için `GameSoundPlayer`

## Kurulum
1. Repoyu klonlayın ve `ColorPulse` klasörünü Xcode ile açın.
2. Hedef platformu iOS 16+ olarak ayarlayın.
3. `Assets.xcassets` içine `success.wav`, `error.wav` ve `streak.wav` seslerini ekleyin (opsiyonel).
4. Gerçek cihaz veya simülatörde çalıştırın.

## Oynanış
- Geri sayım bittiğinde 4x4 panoda hedef karolar parlar.
- Doğru karo: + skor, süre bonusu ve kombo artışı.
- Yanlış karo: - skor, kombo sıfırlama ve kilitlenme.
- Zaman bitince veya 3 can biterse oyun sona erer.

Bol şans!
