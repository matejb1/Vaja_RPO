import { InjectionToken } from '@angular/core';

/**
 * Konfiguracija, ki se naloži ob zagonu iz /config.json
 * (v Dockerju jo entrypoint prepiše z env spremenljivkami).
 */
export interface AppRuntimeConfig {
  API_URL: string;
  KEYCLOAK_URL: string;
  KEYCLOAK_REALM: string;
  KEYCLOAK_CLIENT_ID: string;
}

export const APP_CONFIG = new InjectionToken<AppRuntimeConfig>('APP_CONFIG');

const REQUIRED_KEYS: (keyof AppRuntimeConfig)[] = ['API_URL', 'KEYCLOAK_URL', 'KEYCLOAK_REALM', 'KEYCLOAK_CLIENT_ID'];

export async function loadRuntimeConfig(): Promise<AppRuntimeConfig> {
  const response = await fetch('/config.json', { cache: 'no-store' });
  if (!response.ok) {
    throw new Error(`Failed to load /config.json (HTTP ${response.status})`);
  }

  const config = await response.json();
  // API_URL je lahko prazen (relativno prek proxyja), ostali ne
  const missing = REQUIRED_KEYS.filter(key =>
    typeof config?.[key] !== 'string' || (key !== 'API_URL' && config[key].trim() === ''));
  if (missing.length > 0) {
    throw new Error(`Invalid /config.json, missing or empty: ${missing.join(', ')}`);
  }

  return config as AppRuntimeConfig;
}
