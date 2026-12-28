package com.mycompany.eshop.repository;

import com.mycompany.eshop.domain.ShopItem;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ShopItemRepository extends JpaRepository<ShopItem, Long> {

    Optional<ShopItem> findFirstByItemIdOrderByIdAsc(Long itemId);

}
