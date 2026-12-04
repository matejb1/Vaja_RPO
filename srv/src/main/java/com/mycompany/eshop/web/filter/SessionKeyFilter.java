package com.mycompany.eshop.web.filter;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.Duration;
import java.util.Arrays;
import java.util.Optional;
import java.util.UUID;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.ResponseCookie;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

/**
 * Poskrbi, da ima vsak /api/** request cookie {@code session_key}.
 * Če ga request že ima, se obdrži; sicer se generira nov in nastavi na response.
 * Vrednost je dostopna prek {@link SessionKeyUtils#getCurrentSessionKey()}.
 */
@Component
public class SessionKeyFilter extends OncePerRequestFilter {

    private static final Logger LOG = LoggerFactory.getLogger(SessionKeyFilter.class);

    private static final Duration MAX_AGE = Duration.ofDays(30);

    @Override
    protected boolean shouldNotFilter(HttpServletRequest request) {
        return HttpMethod.OPTIONS.matches(request.getMethod()) || !request.getRequestURI().startsWith(request.getContextPath() + "/api/");
    }

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)
        throws ServletException, IOException {
        Optional<String> existingKey = readSessionKey(request);
        existingKey.ifPresent(key -> LOG.debug("session_key from request: {} ({})", key, request.getRequestURI()));

        String sessionKey = existingKey.orElseGet(() -> {
            String newKey = UUID.randomUUID().toString();
            LOG.debug("No session_key cookie on {}, generated new: {}", request.getRequestURI(), newKey);
            ResponseCookie cookie = ResponseCookie.from(SessionKeyUtils.COOKIE_NAME, newKey)
                .httpOnly(true)
                .secure(false) // lokalno http; v produkciji (https) nastavi na true
                .path("/")
                .sameSite("Lax")
                .maxAge(MAX_AGE)
                .build();
            response.addHeader(HttpHeaders.SET_COOKIE, cookie.toString());
            return newKey;
        });

        request.setAttribute(SessionKeyUtils.REQUEST_ATTRIBUTE, sessionKey);
        filterChain.doFilter(request, response);
    }

    private Optional<String> readSessionKey(HttpServletRequest request) {
        Cookie[] cookies = request.getCookies();
        if (cookies == null) {
            return Optional.empty();
        }
        return Arrays.stream(cookies)
            .filter(c -> SessionKeyUtils.COOKIE_NAME.equals(c.getName()))
            .map(Cookie::getValue)
            .filter(v -> v != null && !v.isBlank() && v.length() <= SessionKeyUtils.MAX_LENGTH)
            .findFirst();
    }
}
