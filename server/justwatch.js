// JustWatch upstream ("Where to watch", "My services"). Its unofficial
// GraphQL API answers browsers only on its own sites and localhost, so the
// web app asks through here. Clients pick one of two fixed queries and send
// plain values, never GraphQL (no open proxy).
const { DAY } = require('./cache');

const ENDPOINT = 'https://apis.justwatch.com/graphql';

const OFFERS = `
query S($f: TitleFilter!, $country: Country!, $language: Language!) {
  popularTitles(country: $country, filter: $f, first: 10) {
    edges { node {
      content(country: $country, language: $language) {
        title originalTitle originalReleaseYear externalIds { imdbId }
      }
      offers(country: $country, platform: WEB) {
        monetizationType standardWebURL
        package { clearName icon(profile: S100) }
      }
    } }
  }
}`;

const SERVICES = `
query P($country: Country!) {
  packages(country: $country, platform: WEB, includeAddons: false) {
    clearName monetizationTypes icon(profile: S100)
  }
}`;

/** The upstream request for a /watch/ URL: { key, ttl, payload }, or null
 *  when the path or a value isn't one the app sends. */
function watchRequest(url) {
  const country = url.searchParams.get('country') ?? '';
  if (!/^[A-Z]{2}$/.test(country)) return null;
  if (url.pathname === '/watch/services') {
    return {
      key: `justwatch:services:${country}`,
      ttl: 7 * DAY,
      payload: { query: SERVICES, variables: { country } },
    };
  }
  if (url.pathname !== '/watch/offers') return null;
  const type = url.searchParams.get('type');
  const name = (url.searchParams.get('q') ?? '').trim();
  if (!['SHOW', 'MOVIE'].includes(type) || !name || name.length > 300) return null;
  return {
    key: `justwatch:offers:${country}:${type}:${name}`,
    ttl: DAY,
    payload: {
      query: OFFERS,
      variables: { f: { searchQuery: name, objectTypes: [type] }, country, language: 'en' },
    },
  };
}

/** { status: 200, body }; throws on anything that must not be cached. */
async function askJustWatch(payload, fetchImpl = fetch) {
  const res = await fetchImpl(ENDPOINT, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload),
    signal: AbortSignal.timeout(10_000), // the app gives up after 12 s
  });
  if (!res.ok) throw new Error(`JustWatch HTTP ${res.status}`);
  const body = await res.text();
  const { data, errors } = JSON.parse(body);
  // GraphQL errors arrive as HTTP 200. BAD_REQUEST means JustWatch doesn't
  // cover the country (our values are validated): a real, empty answer.
  if (!data && errors?.[0]?.extensions?.code !== 'BAD_REQUEST') {
    throw new Error(`JustWatch: ${errors?.[0]?.message ?? 'no data'}`);
  }
  return { status: 200, body };
}

module.exports = { watchRequest, askJustWatch };
