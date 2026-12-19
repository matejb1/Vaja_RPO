package com.mycompany.eshop.service;

import com.mycompany.eshop.dto.CreateReviewDTO;
import com.mycompany.eshop.dto.ItemReviewDTO;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface ReviewService {
    Page<ItemReviewDTO> getReviewsForItem(long itemId, Pageable pageable);

    ItemReviewDTO addReview(long itemId, CreateReviewDTO createReviewDTO);
}
