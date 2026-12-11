// The app's password rules (lib/services/password_policy.dart), shared by the
// reset page (browser) and the server (require), which enforces them.
(function (root) {
  function passwordRules(password, email, name) {
    const p = password.toLowerCase();
    const words = [name || '', (email || '').split('@')[0]]
      .flatMap((s) => s.toLowerCase().split(/[^a-z0-9]+/))
      .filter((w) => w.length >= 3);
    const reusesName = words.some((w) => w.length < 4
      ? p.includes(w)
      : Array.from({ length: w.length - 3 }, (_, i) => w.slice(i, i + 4)).some((s) => p.includes(s)));
    return [
      ['At least 8 characters', password.length >= 8],
      ['An uppercase letter', /[A-Z]/.test(password)],
      ['A lowercase letter', /[a-z]/.test(password)],
      ['A number', /[0-9]/.test(password)],
      ['No part of your name or email', !reusesName],
    ];
  }
  const api = {
    passwordRules,
    passwordProblems: (pw, email, name) =>
      passwordRules(pw, email, name).filter((r) => !r[1]).map((r) => r[0]),
  };
  if (typeof module === 'object' && module.exports) module.exports = api;
  else Object.assign(root, api);
})(this);
