import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthkicks_mobile/core/localization/app_localizations.dart';

Set<String> _extractPlaceholders(String value) {
  return RegExp(r'\{([a-zA-Z0-9_]+)\}')
      .allMatches(value)
      .map((m) => m.group(1)!)
      .toSet();
}

void main() {
  group('AppLocalizations - Generated ARB Translations Suite for 7 Languages', () {
    const supportedCodes = ['fr', 'en', 'nl', 'es', 'de', 'ar', 'zh'];

    test('Delegate supports exactly the 7 frontend languages', () {
      const delegate = AppLocalizations.delegate;
      for (final code in supportedCodes) {
        expect(delegate.isSupported(Locale(code)), isTrue);
      }
      expect(delegate.isSupported(const Locale('it')), isFalse);
      expect(delegate.isSupported(const Locale('pt')), isFalse);
    });

    test('All 7 ARB files maintain 100% key and placeholder parity', () {
      final templateFile = File('lib/l10n/app_en.arb');
      expect(templateFile.existsSync(), isTrue);

      final templateJson =
          jsonDecode(templateFile.readAsStringSync()) as Map<String, dynamic>;
      final refEntries = Map<String, String>.fromEntries(
        templateJson.entries
            .where((e) => !e.key.startsWith('@'))
            .map((e) => MapEntry(e.key, e.value as String)),
      );
      final refKeys = refEntries.keys.toList()..sort();

      for (final code in supportedCodes) {
        final arbFile = File('lib/l10n/app_$code.arb');
        expect(arbFile.existsSync(), isTrue, reason: 'Missing ARB file for $code');

        final arbJson =
            jsonDecode(arbFile.readAsStringSync()) as Map<String, dynamic>;
        final entries = Map<String, String>.fromEntries(
          arbJson.entries
              .where((e) => !e.key.startsWith('@'))
              .map((e) => MapEntry(e.key, e.value as String)),
        );
        final keys = entries.keys.toList()..sort();

        expect(keys, equals(refKeys), reason: 'Key mismatch in app_$code.arb');

        for (final key in refKeys) {
          expect(
            _extractPlaceholders(entries[key]!),
            equals(_extractPlaceholders(refEntries[key]!)),
            reason: 'Placeholder mismatch in app_$code.arb for key "$key"',
          );
        }
      }
    });

    test('Each of the 7 languages translates fall types without raw fallbacks', () {
      final fallTypes = [
        'fall_forward',
        'fall_backward',
        'fall_lateral',
        'fall_recovery',
        'stand_up',
        'lie_down',
        'lying_supine',
        'lying_prone',
        'lying_lateral',
        'fall_generic',
        'fall_detected',
        'free_fall',
      ];

      for (final code in supportedCodes) {
        final l10n = lookupAppLocalizations(Locale(code));
        for (final fall in fallTypes) {
          final translated = l10n.translateEventType(fall);
          expect(translated, isNotEmpty, reason: 'Failed for $fall in $code');
          expect(translated, isNot(fall), reason: 'Unmapped raw key for $fall in $code');
        }
      }
    });

    test('Specific fall translations match expected terms', () {
      final fr = lookupAppLocalizations(const Locale('fr'));
      expect(fr.translateEventType('fall_forward'), 'Chute avant');
      expect(fr.translateEventType('fall_backward'), 'Chute arrière');
      expect(fr.translateEventType('fall_lateral'), 'Chute latérale');
      expect(fr.translateEventType('fall_recovery'), 'Chute relevée');
      expect(fr.translateEventType('stand_up'), 'Relevage après chute');

      final en = lookupAppLocalizations(const Locale('en'));
      expect(en.translateEventType('fall_forward'), 'Forward fall');
      expect(en.translateEventType('fall_backward'), 'Backward fall');
      expect(en.translateEventType('fall_lateral'), 'Lateral fall');
      expect(en.translateEventType('fall_recovery'), 'Recovered fall');
      expect(en.translateEventType('stand_up'), 'Standing up');

      final nl = lookupAppLocalizations(const Locale('nl'));
      expect(nl.translateEventType('fall_forward'), 'Val voorover');
      expect(nl.translateEventType('fall_backward'), 'Val achterover');

      final es = lookupAppLocalizations(const Locale('es'));
      expect(es.translateEventType('fall_forward'), 'Caída frontal');
      expect(es.translateEventType('fall_backward'), 'Caída hacia atrás');

      final de = lookupAppLocalizations(const Locale('de'));
      expect(de.translateEventType('fall_forward'), 'Sturz vorwärts');
      expect(de.translateEventType('fall_backward'), 'Sturz rückwärts');

      final ar = lookupAppLocalizations(const Locale('ar'));
      expect(ar.translateEventType('fall_forward'), 'سقوط إلى الأمام');
      expect(ar.translateEventType('fall_backward'), 'سقوط إلى الخلف');

      final zh = lookupAppLocalizations(const Locale('zh'));
      expect(zh.translateEventType('fall_forward'), '向前跌倒');
      expect(zh.translateEventType('fall_backward'), '向后跌倒');
    });

    test('Interpolates placeholders in translations correctly', () {
      final fr = lookupAppLocalizations(const Locale('fr'));
      expect(fr.inactivityThreshold(45), 'Durée avant alerte : 45 minutes');
      expect(fr.inactivityCooldown(10), 'Délai de répétition : 10 minutes');
      expect(fr.studioGaugeSamplesSynced(120), '120 échantillons synchronisés.');

      final en = lookupAppLocalizations(const Locale('en'));
      expect(en.inactivityThreshold(45), 'Duration before alert: 45 minutes');
      expect(en.inactivityCooldown(10), 'Repeat delay: 10 minutes');
      expect(en.studioGaugeSamplesSynced(120), '120 samples synchronized.');
    });
  });
}
