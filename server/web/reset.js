// nextcue.cc/reset#<uid>.<token> (link from the reset email). The token sits
// in the fragment, so it never reaches server logs or a Referer header.
(() => {
  const $ = (id) => document.getElementById(id);
  const [uid, token] = location.hash.slice(1).split('.');
  let email = '';
  let name = '';

  const show = (text, error = false) => {
    $('msg').textContent = text;
    $('msg').className = error ? 'msg error' : 'msg';
  };

  async function post(path, body) {
    let res;
    try {
      res = await fetch(path, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body),
      });
    } catch {
      throw new Error('No connection. Check your internet and try again.');
    }
    const json = await res.json().catch(() => ({}));
    if (!res.ok) throw new Error(json.error || 'Something went wrong. Try again.');
    return json;
  }

  function renderRules() {
    const rules = passwordRules($('password').value, email, name);
    $('rules').replaceChildren(...rules.map(([text, met]) => {
      const li = document.createElement('li');
      li.textContent = text;
      li.className = met ? 'met' : '';
      return li;
    }));
    return rules.every(([, met]) => met);
  }

  function dead(message) {
    $('title').textContent = 'Link not valid';
    $('sub').textContent = message;
  }

  $('password').addEventListener('input', () => { renderRules(); show(''); });

  $('form').addEventListener('submit', async (e) => {
    e.preventDefault();
    if (!renderRules()) return show('The password doesn’t meet every rule yet.', true);
    $('save').disabled = true;
    show('Saving…');
    try {
      await post('/auth/reset-password', { uid, token, password: $('password').value });
      $('form').hidden = true;
      $('title').textContent = 'Password changed';
      $('sub').textContent = `Log in to NextCue with ${email} and your new password. `
        + 'Every device that was signed in has been signed out.';
      show('');
    } catch (err) {
      show(err.message, true);
      $('save').disabled = false;
    }
  });

  if (!uid || !token) {
    dead('This link is incomplete. Open the newest reset email again, or ask for a new one in the app.');
    return;
  }
  post('/auth/reset-check', { uid, token }).then((r) => {
    email = r.email || '';
    name = r.name || '';
    $('sub').textContent = `For ${email}`;
    $('email').value = email;
    $('form').hidden = false;
    renderRules();
    $('password').focus();
  }, (err) => dead(err.message));
})();
