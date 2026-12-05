// TheTVDB v4 upstream. The API key and the login token live only here.
const BASE = 'https://api4.thetvdb.com/v4';
const TOKEN_MAX_AGE = 20 * 60 * 60 * 1000; // TVDB tokens last a month

/** Paths the app uses; anything else is refused (no open proxy). */
const ALLOWED = /^\/(search|series|movies|episodes|seasons|artwork|people)(\/[A-Za-z0-9/_-]*)?$/;

function tvdbClient(apiKey, fetchImpl = fetch) {
  let token = null;
  let tokenAt = 0;
  let loggingIn = null;

  async function login() {
    const res = await fetchImpl(`${BASE}/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ apikey: apiKey }),
      signal: AbortSignal.timeout(15_000),
    });
    if (!res.ok) throw new Error(`TVDB login failed: HTTP ${res.status}`);
    token = (await res.json()).data.token;
    tokenAt = Date.now();
  }

  const ensureToken = (force) => {
    if (!force && token && Date.now() - tokenAt < TOKEN_MAX_AGE) return Promise.resolve();
    return (loggingIn ??= login().finally(() => { loggingIn = null; }));
  };

  /** GET `pathAndQuery` ("/series/1/extended?short=true"): { status, body }. */
  async function get(pathAndQuery) {
    await ensureToken(false);
    const call = () => fetchImpl(BASE + pathAndQuery, {
      headers: { Authorization: `Bearer ${token}`, Accept: 'application/json' },
      signal: AbortSignal.timeout(15_000),
    });
    let res = await call();
    if (res.status === 401) {
      await ensureToken(true);
      res = await call();
    }
    return { status: res.status, body: await res.text() };
  }

  return { get };
}

module.exports = { tvdbClient, ALLOWED };
