package com.mycompany.eshop.repository;

import com.mycompany.eshop.domain.ItemSpecification;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ItemSpecificationRepository extends JpaRepository<ItemSpecification, Long> {

    List<ItemSpecification> findByItemIdOrderByIdAsc(Long itemId);

}
