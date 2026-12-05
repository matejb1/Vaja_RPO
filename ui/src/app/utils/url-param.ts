// Reads a one-time query parameter (e.g. from the Keycloak profile) and removes it from the address bar
export function takeUrlParam(name: string): string | null {
  const url = new URL(window.location.href);
  const value = url.searchParams.get(name);

  if (value !== null) {
    url.searchParams.delete(name);
    window.history.replaceState(window.history.state, '', url.toString());
  }
  return value;
}
