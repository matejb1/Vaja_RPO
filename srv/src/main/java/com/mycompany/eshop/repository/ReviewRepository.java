package com.mycompany.eshop.repository;

import com.mycompany.eshop.domain.Review;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface ReviewRepository extends JpaRepository<Review, Long> {

    Page<Review> findByItem_Id(Long itemId, Pageable pageable);

    @Query("select avg(r.rating) from Review r where r.item.id = :itemId")
    Double findAverageRatingByItemId(@Param("itemId") Long itemId);
}
