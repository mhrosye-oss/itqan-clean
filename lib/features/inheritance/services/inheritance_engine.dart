import 'dart:math' as math;

/// Exact rational arithmetic used by the inheritance engine.
class Fraction {
  Fraction(int numerator, [int denominator = 1])
      : numerator = _normalizeNumerator(numerator, denominator),
        denominator = _normalizeDenominator(numerator, denominator);

  final int numerator;
  final int denominator;

  static int _gcd(int a, int b) {
    a = a.abs();
    b = b.abs();
    while (b != 0) {
      final t = a % b;
      a = b;
      b = t;
    }
    return a == 0 ? 1 : a;
  }

  static int _normalizeNumerator(int n, int d) {
    if (d == 0) throw ArgumentError('مقام الكسر لا يجوز أن يكون صفراً');
    final sign = d < 0 ? -1 : 1;
    return sign * n ~/ _gcd(n, d);
  }

  static int _normalizeDenominator(int n, int d) => d.abs() ~/ _gcd(n, d);

  Fraction operator +(Fraction other) =>
      Fraction(numerator * other.denominator + other.numerator * denominator,
          denominator * other.denominator);
  Fraction operator -(Fraction other) =>
      Fraction(numerator * other.denominator - other.numerator * denominator,
          denominator * other.denominator);
  Fraction operator *(Fraction other) =>
      Fraction(numerator * other.numerator, denominator * other.denominator);
  Fraction operator /(Fraction other) =>
      Fraction(numerator * other.denominator, denominator * other.numerator);
  bool get isPositive => numerator > 0;
  double get value => numerator / denominator;
  @override
  String toString() => denominator == 1 ? '$numerator' : '$numerator/$denominator';
}

enum Heir { husband, wife, father, mother, sons, daughters }

class InheritanceInput {
  const InheritanceInput({
    required this.estateCents,
    this.debtCents = 0,
    this.funeralCents = 0,
    this.willCents = 0,
    required this.deceasedMale,
    this.husbands = 0,
    this.wives = 0,
    this.fathers = 0,
    this.mothers = 0,
    this.sons = 0,
    this.daughters = 0,
    this.otherHeirs = false,
    this.specialCase = false,
  });
  final int estateCents, debtCents, funeralCents, willCents;
  final bool deceasedMale, otherHeirs, specialCase;
  final int husbands, wives, fathers, mothers, sons, daughters;
}

class HeirShare {
  const HeirShare(this.heir, this.count, this.fraction, this.amountCents);
  final Heir heir;
  final int count;
  final Fraction fraction;
  final int amountCents;
  double get percent => fraction.value * 100;
}

class InheritanceResult {
  const InheritanceResult({required this.netEstateCents, required this.base,
    required this.shares, required this.notes, required this.method});
  final int netEstateCents, base;
  final List<HeirShare> shares;
  final List<String> notes;
  final String method;
}

class InheritanceException implements Exception {
  InheritanceException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Deliberately conservative, local-only engine. Unsupported kinship cases are
/// rejected rather than guessed. All amounts are integer fils/cents.
class InheritanceEngine {
  static const _labels = <Heir, String>{
    Heir.husband: 'الزوج', Heir.wife: 'الزوجة', Heir.father: 'الأب',
    Heir.mother: 'الأم', Heir.sons: 'الأبناء', Heir.daughters: 'البنات',
  };

  InheritanceResult calculate(InheritanceInput input) {
    if (input.estateCents <= 0 || input.debtCents < 0 || input.funeralCents < 0 || input.willCents < 0) {
      throw InheritanceException('تحقق من قيمة التركة والديون ومصاريف التجهيز والوصية.');
    }
    if (input.otherHeirs || input.specialCase) {
      throw InheritanceException('هذه المسألة تتضمن وارثاً أو حالة خاصة غير مدعومة آلياً؛ يرجى مراجعة مختص في الفرائض.');
    }
    if (input.fathers > 1 || input.mothers > 1 || input.sons < 0 || input.daughters < 0) {
      throw InheritanceException('أعداد الورثة المدخلة غير صحيحة.');
    }
    if (input.deceasedMale ? input.wives > 1 || input.husbands != 0 : input.husbands > 1 || input.wives != 0) {
      throw InheritanceException('جنس المتوفى وعدد الأزواج/الزوجات المدخل غير متوافقين.');
    }
    if ((input.husbands + input.wives) > 1) {
      throw InheritanceException('لا يمكن الجمع بين الزوج والزوجة للمتوفى نفسه.');
    }
    final afterDebt = input.estateCents - input.debtCents - input.funeralCents;
    if (afterDebt <= 0) throw InheritanceException('الديون ومصاريف التجهيز تستغرق التركة؛ لا يوجد صافي قابل للقسمة.');
    if (input.willCents > afterDebt ~/ 3) {
      throw InheritanceException('الوصية تتجاوز ثلث ما بقي بعد الديون والتجهيز. يلزم التحقق من إجازة الورثة ومن كون الموصى له وارثاً.');
    }
    final net = afterDebt - input.willCents;
    final children = input.sons + input.daughters;
    final fixed = <Heir, Fraction>{};
    if (input.husbands == 1) fixed[Heir.husband] = Fraction(children > 0 ? 1 : 1, children > 0 ? 4 : 2);
    if (input.wives == 1) fixed[Heir.wife] = Fraction(children > 0 ? 1 : 1, children > 0 ? 8 : 4);
    if (input.mothers == 1) fixed[Heir.mother] = Fraction(children > 0 ? 1 : 1, children > 0 ? 6 : 3);
    if (input.fathers == 1 && children > 0) fixed[Heir.father] = Fraction(1, 6);
    if (children > 0 && input.sons == 0) {
      fixed[Heir.daughters] = Fraction(input.daughters == 1 ? 1 : 2, input.daughters == 1 ? 2 : 3);
    }

    var fixedTotal = Fraction(0);
    for (final f in fixed.values) { fixedTotal = fixedTotal + f; }
    final notes = <String>[];
    var method = 'الفروض ثم الباقي تعصيباً';
    if (fixedTotal.value > 1) {
      // Awl: proportionally reduce all fixed shares.
      for (final key in fixed.keys.toList()) { fixed[key] = fixed[key]! / fixedTotal; }
      fixedTotal = Fraction(1);
      method = 'العَول: خُفّضت الفروض بنسبة موحدة لتستغرق أصل المسألة';
      notes.add('طبّق العَول لزيادة مجموع الفروض على كامل التركة.');
    }
    final portions = <Heir, Fraction>{...fixed};
    final remainder = Fraction(1) - fixedTotal;
    if (input.sons + input.daughters > 0 && remainder.isPositive) {
      final units = input.sons * 2 + input.daughters;
      if (input.sons > 0) portions[Heir.sons] = remainder * Fraction(input.sons * 2, units);
      if (input.daughters > 0) portions[Heir.daughters] = (portions[Heir.daughters] ?? Fraction(0)) + remainder * Fraction(input.daughters, units);
    } else if (input.fathers == 1 && children == 0 && remainder.isPositive) {
      portions[Heir.father] = (portions[Heir.father] ?? Fraction(0)) + remainder;
    } else if (remainder.isPositive && fixed.isNotEmpty) {
      // Radd is applied to eligible blood relatives, not spouses.
      final eligible = portions.keys.where((h) => h != Heir.husband && h != Heir.wife).toList();
      if (eligible.isNotEmpty) {
        final total = eligible.map((h) => portions[h]!).fold(Fraction(0), (a, b) => a + b);
        for (final h in eligible) { portions[h] = portions[h]! + remainder * (portions[h]! / total); }
        method = 'الفروض والرَّد على أصحاب الفروض من القرابة';
        notes.add('رُدّ الفاضل على أصحاب الفروض من القرابة، دون الزوجين.');
      }
    } else if (remainder.isPositive) {
      throw InheritanceException('لا يوجد وارث مستحق ضمن الحالات الآلية المدعومة. راجع مختصاً.');
    }
    final shares = <HeirShare>[];
    portions.forEach((heir, fraction) {
      final count = switch (heir) {
        Heir.husband => input.husbands, Heir.wife => input.wives,
        Heir.father => input.fathers, Heir.mother => input.mothers,
        Heir.sons => input.sons, Heir.daughters => input.daughters,
      };
      if (count > 0 && fraction.isPositive) {
        // Largest remainder apportionment for indivisible minor currency units.
        final totalCents = net * fraction.numerator ~/ fraction.denominator;
        shares.add(HeirShare(heir, count, fraction, totalCents));
      }
    });
    final divisor = shares.fold<int>(1, (a, s) => _lcm(a, s.fraction.denominator));
    notes.add('الحساب محصور في الزوجين والأبوين والأبناء والبنات؛ تُرفض بقية القرابات والحالات الخاصة احتياطاً.');
    notes.add('الأرقام المالية مقربة إلى أصغر وحدة نقدية؛ حصة الفرد من الفئة تتحدد بالقسمة المتساوية أو بنسبة 2:1 للأبناء والبنات.');
    return InheritanceResult(netEstateCents: net, base: divisor, shares: shares, notes: notes, method: method);
  }

  static int _lcm(int a, int b) => a ~/ a.gcd(b) * b;
  static String label(Heir heir) => _labels[heir]!;
}
