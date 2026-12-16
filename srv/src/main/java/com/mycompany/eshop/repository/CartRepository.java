package com.mycompany.eshop.repository;

import com.mycompany.eshop.domain.Cart;
import java.time.Instant;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CartRepository extends JpaRepository<Cart, Long> {
    Optional<Cart> findBySessionKey(String sessionKey);

    long deleteByExpiresAtBefore(Instant now);
}
