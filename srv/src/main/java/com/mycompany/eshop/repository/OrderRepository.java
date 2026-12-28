package com.mycompany.eshop.repository;

import com.mycompany.eshop.domain.Order;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface OrderRepository extends JpaRepository<Order, Long> {

    Page<Order> findByUser_IdOrderByCreatedDateDesc(Long userId, Pageable pageable);

    List<Order> findByStatus_Code(String code);
}
