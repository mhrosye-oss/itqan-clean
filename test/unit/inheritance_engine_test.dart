import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/features/inheritance/services/inheritance_engine.dart';

void main() {
  final engine = InheritanceEngine();
  test('wife, one son and one daughter: 1/8 then residuary 2:1', () {
    final result = engine.calculate(const InheritanceInput(estateCents: 120000,
      deceasedMale: true, wives: 1, sons: 1, daughters: 1));
    expect(result.shares.firstWhere((s) => s.heir == Heir.wife).fraction.toString(), '1/8');
    expect(result.shares.firstWhere((s) => s.heir == Heir.sons).fraction.toString(), '7/12');
    expect(result.shares.firstWhere((s) => s.heir == Heir.daughters).fraction.toString(), '7/24');
  });
  test('parents and single daughter receive prescribed shares and father residuary', () {
    final result = engine.calculate(const InheritanceInput(estateCents: 100000,
      deceasedMale: true, fathers: 1, mothers: 1, daughters: 1));
    expect(result.shares.firstWhere((s) => s.heir == Heir.mother).fraction.toString(), '1/6');
    expect(result.shares.firstWhere((s) => s.heir == Heir.daughters).fraction.toString(), '1/2');
    expect(result.shares.firstWhere((s) => s.heir == Heir.father).fraction.toString(), '1/3');
  });
  test('rejects unhandled kinship instead of guessing', () {
    expect(() => engine.calculate(const InheritanceInput(estateCents: 10000,
      deceasedMale: true, otherHeirs: true)), throwsA(isA<InheritanceException>()));
  });
  test('rejects contradictory spouse selection', () {
    expect(() => engine.calculate(const InheritanceInput(estateCents: 10000,
      deceasedMale: true, husbands: 1)), throwsA(isA<InheritanceException>()));
  });
}
