package com.mycompany.eshop.web.filter;

import java.util.Optional;
import org.springframework.web.context.request.RequestAttributes;
import org.springframework.web.context.request.RequestContextHolder;

/**
 * Util za dostop do {@code session_key} trenutnega requesta.
 * Vrednost nastavi {@link SessionKeyFilter}.
 */
public final class SessionKeyUtils {

    public static final String COOKIE_NAME = "session_key";

    public static final String REQUEST_ATTRIBUTE = SessionKeyUtils.class.getName() + ".KEY";

    /** Največja dolžina ključa (stolpec CART.SESSION_KEY). */
    public static final int MAX_LENGTH = 100;

    private SessionKeyUtils() {}

    /**
     * Vrne session key trenutnega requesta.
     *
     * @return session key ali prazen Optional, če nismo znotraj HTTP requesta (oz. filter ni tekel).
     */
    public static Optional<String> getCurrentSessionKey() {
        RequestAttributes attributes = RequestContextHolder.getRequestAttributes();
        if (attributes == null) {
            return Optional.empty();
        }
        Object value = attributes.getAttribute(REQUEST_ATTRIBUTE, RequestAttributes.SCOPE_REQUEST);
        return value instanceof String key ? Optional.of(key) : Optional.empty();
    }

    /**
     * Vrne session key trenutnega requesta.
     *
     * @return session key.
     * @throws IllegalStateException če ključa ni.
     */
    public static String requireCurrentSessionKey() {
        return getCurrentSessionKey().orElseThrow(() -> new IllegalStateException("Session key is not available for current request"));
    }
}
