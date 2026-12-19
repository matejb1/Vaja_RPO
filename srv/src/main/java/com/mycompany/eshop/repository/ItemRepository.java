package com.mycompany.eshop.repository;

import com.mycompany.eshop.domain.Item;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

@Repository
public interface ItemRepository extends JpaRepository<Item, Long>, JpaSpecificationExecutor<Item> {

    @EntityGraph(attributePaths = "brand")
    Optional<Item> findWithBrandById(Long id);

    List<Item> findByFavoriteTrueOrderByIdAsc();

}
