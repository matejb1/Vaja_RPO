package com.mycompany.eshop.security;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * Označi REST endpoint kot javen (dostopen brez JWT).
 * <p>
 * Na razredu velja za vse endpointe controllerja, na metodi samo za to metodo.
 * Poti se ob zagonu samodejno dodajo med {@code permitAll()} v {@code SecurityConfiguration}.
 */
@Documented
@Retention(RetentionPolicy.RUNTIME)
@Target({ ElementType.TYPE, ElementType.METHOD })
public @interface PublicEndpoint {}
