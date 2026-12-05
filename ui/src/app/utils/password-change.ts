const PASSWORD_CHANGED_KEY = 'tacek-password-changed';

// After Keycloak's "new password" form Keycloak returns to the app with
// kc_action=UPDATE_PASSWORD&kc_action_status=success (in the URL hash or query).
// keycloak-js removes these while it starts, so this runs in main.ts BEFORE the app boots
// and remembers the result for the success notice.
export function capturePasswordChange(): void {
  const params = new URLSearchParams(`${window.location.search}&${window.location.hash.replace(/^#/, '')}`);
  const changed = params.get('kc_action_status') === 'success'
    && (params.get('kc_action') ?? 'UPDATE_PASSWORD').toUpperCase() === 'UPDATE_PASSWORD';  // older Keycloak sends no kc_action

  if (changed) {
    try {
      sessionStorage.setItem(PASSWORD_CHANGED_KEY, '1');
    } catch {
      // storage blocked: no notice
    }
  }
}

// true once after a successful password change
export function takePasswordChange(): boolean {
  try {
    const changed = sessionStorage.getItem(PASSWORD_CHANGED_KEY) === '1';
    sessionStorage.removeItem(PASSWORD_CHANGED_KEY);
    return changed;
  } catch {
    return false;
  }
}
