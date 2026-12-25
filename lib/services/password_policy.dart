import '../l10n/l10n.dart';
/// Rules for a new password, in display order, each with whether it's met.
///
/// "Part of your name or email" means any 4 consecutive characters of a
/// word in the display name or the email's local part (3-letter words must
/// not appear whole), compared case-insensitively.
List<(String, bool)> passwordRules(String password,
    {String email = '', String name = ''}) {
  final p = password.toLowerCase();
  final words = [name, email.split('@').first]
      .expand((s) => s.toLowerCase().split(RegExp('[^a-z0-9]+')))
      .where((w) => w.length >= 3);
  final reusesName = words.any((w) => w.length < 4
      ? p.contains(w)
      : List.generate(w.length - 3, (i) => w.substring(i, i + 4)).any(p.contains));
  return [
    (l10n.ruleLength, password.length >= 8),
    (l10n.ruleUpper, password.contains(RegExp('[A-Z]'))),
    (l10n.ruleLower, password.contains(RegExp('[a-z]'))),
    (l10n.ruleNumber, password.contains(RegExp('[0-9]'))),
    (l10n.ruleNoName, !reusesName),
  ];
}

/// The unmet rules (empty when the password is acceptable).
List<String> passwordProblems(String password,
        {String email = '', String name = ''}) =>
    [
      for (final (rule, ok) in passwordRules(password, email: email, name: name))
        if (!ok) rule,
    ];
