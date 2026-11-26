import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_araba_tamir_cocuk/oyun_araba_tamir_cocuk.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(arabaTamirCocukConfig.title.length, 33);
    expect(arabaTamirCocukConfig.tagline.length, 33);
    for (final s in arabaTamirCocukConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(arabaTamirCocukConfig.gameId, arabaTamirCocukId);
    expect(arabaTamirCocukRules.gameId, arabaTamirCocukId);
    expect(arabaTamirCocukConfig.kidsMode, isTrue);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(arabaTamirCocukRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: arabaTamirCocukId, optionalMechanics: arabaTamirCocukRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(arabaTamirCocukRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
