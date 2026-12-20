import { KeycloakConfig, KeycloakInitOptions } from 'keycloak-js';

export const environment = {
  // relativno: API gre prek nginx proxyja (/api/ -> srv)
  apiUrl: '',
  keycloak: {
    config: {
      // zamenja Dockerfile (build arg KEYCLOAK_URL)
      url: '__KEYCLOAK_URL__',
      realm: 'eshop',
      clientId: 'frontend',
    } satisfies KeycloakConfig,
    initOptions: {
      onLoad: 'check-sso',
      silentCheckSsoRedirectUri: window.location.origin + '/silent-check-sso.html',
      checkLoginIframe: false,
      pkceMethod: 'S256',
    } satisfies KeycloakInitOptions,
  },
};
