import { KeycloakConfig, KeycloakInitOptions } from 'keycloak-js';

export const environment = {
  apiUrl: 'http://localhost:8081',
  keycloak: {
    config: {
      url: 'http://localhost:8080',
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
