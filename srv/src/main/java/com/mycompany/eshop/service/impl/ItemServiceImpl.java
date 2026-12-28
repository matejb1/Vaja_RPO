package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.dto.ItemDTO;
import com.mycompany.eshop.dto.ItemDetailDTO;
import java.util.List;
import com.mycompany.eshop.exception.BusinessErrorCode;
import com.mycompany.eshop.exception.RuleViolationException;
import com.mycompany.eshop.repository.ItemRepository;
import com.mycompany.eshop.repository.ItemSpecificationRepository;
import com.mycompany.eshop.repository.ReviewRepository;
import com.mycompany.eshop.repository.ShopItemRepository;
import com.mycompany.eshop.service.ItemService;
import com.mycompany.eshop.service.mapper.ItemMapper;
import com.mycompany.eshop.service.mapper.ItemSpecificationMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class ItemServiceImpl implements ItemService {

    private final ItemRepository itemRepository;
    private final ItemMapper itemMapper;
    private final ReviewRepository reviewRepository;
    private final ShopItemRepository shopItemRepository;
    private final ItemSpecificationRepository itemSpecificationRepository;
    private final ItemSpecificationMapper itemSpecificationMapper;

    ItemServiceImpl(ItemRepository itemRepository, ItemMapper itemMapper, ReviewRepository reviewRepository,
                    ShopItemRepository shopItemRepository, ItemSpecificationRepository itemSpecificationRepository,
                    ItemSpecificationMapper itemSpecificationMapper) {
        this.itemRepository = itemRepository;
        this.itemMapper = itemMapper;
        this.reviewRepository = reviewRepository;
        this.shopItemRepository = shopItemRepository;
        this.itemSpecificationRepository = itemSpecificationRepository;
        this.itemSpecificationMapper = itemSpecificationMapper;
    }

    @Override
    public ItemDetailDTO getItemDetail(long id) {
        ItemDetailDTO dto = itemRepository
            .findWithBrandById(id)
            .map(itemMapper::toDetailDto)
            .orElseThrow(() -> new RuleViolationException(BusinessErrorCode.ITEM_NOT_EXISTS, Long.toString(id)));
        dto.setAvgRating(reviewRepository.findAverageRatingByItemId(id));
        dto.setIdShop(shopItemRepository.findFirstByItemIdOrderByIdAsc(id)
            .map(si -> si.getShop().getId())
            .orElse(null));
        dto.setSpecifications(itemSpecificationMapper.toDtoList(itemSpecificationRepository.findByItemIdOrderByIdAsc(id)));
        return dto;
    }

    @Override
    public List<ItemDTO> getFavoriteItems() {
        return itemRepository.findByFavoriteTrueOrderByIdAsc().stream().map(itemMapper::toDto).toList();
    }
}
