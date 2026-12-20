package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.dto.ItemDTO;
import com.mycompany.eshop.dto.ItemDetailDTO;
import java.util.List;
import com.mycompany.eshop.exception.BusinessErrorCode;
import com.mycompany.eshop.exception.RuleViolationException;
import com.mycompany.eshop.repository.ItemRepository;
import com.mycompany.eshop.repository.ReviewRepository;
import com.mycompany.eshop.service.ItemService;
import com.mycompany.eshop.service.mapper.ItemMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class ItemServiceImpl implements ItemService {

    private final ItemRepository itemRepository;
    private final ItemMapper itemMapper;
    private final ReviewRepository reviewRepository;

    ItemServiceImpl(ItemRepository itemRepository, ItemMapper itemMapper, ReviewRepository reviewRepository) {
        this.itemRepository = itemRepository;
        this.itemMapper = itemMapper;
        this.reviewRepository = reviewRepository;
    }

    @Override
    public ItemDetailDTO getItemDetail(long id) {
        ItemDetailDTO dto = itemRepository
            .findWithBrandById(id)
            .map(itemMapper::toDetailDto)
            .orElseThrow(() -> new RuleViolationException(BusinessErrorCode.ITEM_NOT_EXISTS, Long.toString(id)));
        dto.setAvgRating(reviewRepository.findAverageRatingByItemId(id));
        return dto;
    }

    @Override
    public List<ItemDTO> getFavoriteItems() {
        return itemRepository.findByFavoriteTrueOrderByIdAsc().stream().map(itemMapper::toDto).toList();
    }
}
