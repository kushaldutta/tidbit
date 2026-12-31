/**
 * Parse OAuth / magic-link callback URLs.
 * expo-auth-session no longer exports QueryParams as a public subpath.
 */
export function getAuthQueryParams(input) {
  const url = new URL(input, 'https://phony.example');
  const errorCode = url.searchParams.get('errorCode');
  url.searchParams.delete('errorCode');

  const params = Object.fromEntries(url.searchParams);
  if (url.hash) {
    new URLSearchParams(url.hash.replace(/^#/, '')).forEach((value, key) => {
      params[key] = value;
    });
  }

  return { errorCode, params };
}
