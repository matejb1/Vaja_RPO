package com.mycompany.eshop.repository;

import com.mycompany.eshop.domain.OrderItem;
import java.util.Collection;
import java.util.List;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface OrderItemRepository extends JpaRepository<OrderItem, Long> {

    @EntityGraph(attributePaths = "item")
    List<OrderItem> findByOrder_IdIn(Collection<Long> orderIds);
}
