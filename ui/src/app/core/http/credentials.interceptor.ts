import { HttpInterceptorFn } from '@angular/common/http';
import { environment } from '../../../environments/environment';

/**
 * Doda withCredentials na requeste proti našemu API-ju,
 * da brskalnik shrani in pošilja cookie session_key (cross-origin).
 */
export const CredentialsInterceptor: HttpInterceptorFn = (req, next) =>
  req.url.startsWith(environment.apiUrl) ? next(req.clone({ withCredentials: true })) : next(req);
