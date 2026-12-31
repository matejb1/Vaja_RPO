import { inject } from '@angular/core';
import { HttpInterceptorFn } from '@angular/common/http';
import { APP_CONFIG } from '../config/app-config';

/**
 * Doda withCredentials na requeste proti našemu API-ju,
 * da brskalnik shrani in pošilja cookie session_key (cross-origin).
 */
export const CredentialsInterceptor: HttpInterceptorFn = (req, next) =>
  req.url.startsWith(inject(APP_CONFIG).API_URL) ? next(req.clone({ withCredentials: true })) : next(req);
