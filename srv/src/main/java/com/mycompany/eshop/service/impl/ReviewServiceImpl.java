package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.domain.Item;
import com.mycompany.eshop.domain.Review;
import com.mycompany.eshop.dto.CreateReviewDTO;
import com.mycompany.eshop.dto.ItemReviewDTO;
import com.mycompany.eshop.exception.BusinessErrorCode;
import com.mycompany.eshop.exception.RuleViolationException;
import com.mycompany.eshop.repository.ItemRepository;
import com.mycompany.eshop.repository.ReviewRepository;
import com.mycompany.eshop.service.ReviewService;
import com.mycompany.eshop.service.UserService;
import com.mycompany.eshop.service.mapper.ReviewMapper;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class ReviewServiceImpl implements ReviewService {

    private static final int MIN_RATING = 0;
    private static final int MAX_RATING = 5;

    private final ReviewRepository reviewRepository;
    private final ItemRepository itemRepository;
    private final UserService userService;
    private final ReviewMapper reviewMapper;

    ReviewServiceImpl(
        ReviewRepository reviewRepository,
        ItemRepository itemRepository,
        UserService userService,
        ReviewMapper reviewMapper
    ) {
        this.reviewRepository = reviewRepository;
        this.itemRepository = itemRepository;
        this.userService = userService;
        this.reviewMapper = reviewMapper;
    }

    @Override
    @Transactional(readOnly = true)
    public Page<ItemReviewDTO> getReviewsForItem(long itemId, Pageable pageable) {
        if (!itemRepository.existsById(itemId)) {
            throw new RuleViolationException(BusinessErrorCode.ITEM_NOT_EXISTS, Long.toString(itemId));
        }
        return reviewRepository.findByItem_Id(itemId, pageable).map(reviewMapper::toItemReviewDto);
    }

    @Override
    public ItemReviewDTO addReview(long itemId, CreateReviewDTO createReviewDTO) {
        Integer rating = createReviewDTO.getRating();
        if (rating == null || rating < MIN_RATING || rating > MAX_RATING) {
            throw new RuleViolationException(BusinessErrorCode.INVALID_RATING, String.valueOf(rating));
        }

        Item item = itemRepository
            .findById(itemId)
            .orElseThrow(() -> new RuleViolationException(BusinessErrorCode.ITEM_NOT_EXISTS, Long.toString(itemId)));

        Review review = new Review();
        review.setRating(rating);
        review.setDescription(createReviewDTO.getDescription());
        review.setItem(item);
        review.setUser(userService.getCurrentUser());
        review = reviewRepository.save(review);
        return reviewMapper.toItemReviewDto(review);
    }
}
