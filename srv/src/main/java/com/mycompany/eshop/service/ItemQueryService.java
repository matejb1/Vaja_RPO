package com.mycompany.eshop.service;

import com.mycompany.eshop.domain.AbstractAuditingEntity_;
import com.mycompany.eshop.domain.Brand_;
import com.mycompany.eshop.domain.Category_;
import com.mycompany.eshop.domain.Item;
import com.mycompany.eshop.domain.Item_;
import com.mycompany.eshop.domain.ShopItem_;
import com.mycompany.eshop.domain.Shop_;
import com.mycompany.eshop.domain.Supplier_;
import com.mycompany.eshop.dto.ItemDTO;
import com.mycompany.eshop.dto.criteria.ItemCriteria;
import com.mycompany.eshop.repository.ItemRepository;
import com.mycompany.eshop.service.mapper.ItemMapper;
import jakarta.persistence.criteria.JoinType;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tech.jhipster.service.QueryService;

/**
 * Filtriranje {@link Item} entitet glede na {@link ItemCriteria}.
 */
@Service
@Transactional(readOnly = true)
public class ItemQueryService extends QueryService<Item> {

    private final ItemRepository itemRepository;
    private final ItemMapper itemMapper;

    public ItemQueryService(ItemRepository itemRepository, ItemMapper itemMapper) {
        this.itemRepository = itemRepository;
        this.itemMapper = itemMapper;
    }

    public Page<ItemDTO> findByCriteria(ItemCriteria criteria, Pageable pageable) {
        return itemRepository.findAll(createSpecification(criteria), pageable).map(itemMapper::toDto);
    }

    public long countByCriteria(ItemCriteria criteria) {
        return itemRepository.count(createSpecification(criteria));
    }

    protected Specification<Item> createSpecification(ItemCriteria criteria) {
        Specification<Item> spec = Specification.unrestricted();
        if (criteria == null) {
            return spec;
        }
        if (criteria.getDistinct() != null) {
            spec = spec.and(distinct(criteria.getDistinct()));
        }
        if (criteria.getId() != null) {
            spec = spec.and(buildRangeSpecification(criteria.getId(), Item_.id));
        }
        if (criteria.getTitle() != null) {
            spec = spec.and(buildStringSpecification(criteria.getTitle(), Item_.title));
        }
        if (criteria.getShortDescription() != null) {
            spec = spec.and(buildStringSpecification(criteria.getShortDescription(), Item_.shortDescription));
        }
        if (criteria.getStock() != null) {
            spec = spec.and(buildRangeSpecification(criteria.getStock(), Item_.stock));
        }
        if (criteria.getItemPriceNoVat() != null) {
            spec = spec.and(buildRangeSpecification(criteria.getItemPriceNoVat(), Item_.itemPriceNoVat));
        }
        if (criteria.getItemPriceVat() != null) {
            spec = spec.and(buildRangeSpecification(criteria.getItemPriceVat(), Item_.itemPriceVat));
        }
        if (criteria.getVat() != null) {
            spec = spec.and(buildRangeSpecification(criteria.getVat(), Item_.vat));
        }
        if (criteria.getCreatedDate() != null) {
            spec = spec.and(buildRangeSpecification(criteria.getCreatedDate(), AbstractAuditingEntity_.createdDate));
        }
        if (criteria.getBrandId() != null) {
            spec = spec.and(buildSpecification(criteria.getBrandId(), root -> root.join(Item_.brand, JoinType.LEFT).get(Brand_.id)));
        }
        if (criteria.getCategoryId() != null) {
            spec = spec.and(
                buildSpecification(criteria.getCategoryId(), root -> root.join(Item_.category, JoinType.LEFT).get(Category_.id))
            );
        }
        if (criteria.getSupplierId() != null) {
            spec = spec.and(
                buildSpecification(criteria.getSupplierId(), root -> root.join(Item_.supplier, JoinType.LEFT).get(Supplier_.id))
            );
        }
        if (criteria.getShopId() != null) {
            // join na kolekcijo shopItems lahko podvoji iteme -> distinct
            spec = spec.and(distinct(true));
            spec = spec.and(
                buildSpecification(criteria.getShopId(), root ->
                    root.join(Item_.shopItems, JoinType.LEFT).join(ShopItem_.shop, JoinType.LEFT).get(Shop_.id)
                )
            );
        }
        return spec;
    }
}
