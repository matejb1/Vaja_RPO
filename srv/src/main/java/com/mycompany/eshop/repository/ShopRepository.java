package com.mycompany.eshop.repository;

import com.mycompany.eshop.domain.Shop;
import com.mycompany.eshop.dto.ShopCodeDTO;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ShopRepository extends JpaRepository<Shop, Long> {

    @Query(
        "select new com.mycompany.eshop.dto.ShopCodeDTO(s.id, s.name, a.streetName, a.streetNumber, a.postalCode, a.city) " +
        "from Shop s left join s.address a order by s.name"
    )
    List<ShopCodeDTO> findAllShopCodes();
}
