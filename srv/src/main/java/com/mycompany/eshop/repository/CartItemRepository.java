package com.mycompany.eshop.repository;

import com.mycompany.eshop.domain.CartItem;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface CartItemRepository extends JpaRepository<CartItem, Long> {
    // @EntityGraph(attributePaths = "item")
    List<CartItem> findByCart_Id(Long cartId);

    Optional<CartItem> findByCart_IdAndItem_Id(Long cartId, Long itemId);

    long countByCart_Id(Long cartId);

    @Modifying
    @Query("delete from CartItem ci where ci.cart.id = :cartId")
    int deleteAllByCartId(@Param("cartId") Long cartId);
}
