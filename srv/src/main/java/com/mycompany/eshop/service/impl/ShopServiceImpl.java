package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.dto.ShopCodeDTO;
import com.mycompany.eshop.dto.ShopDetailsDTO;
import com.mycompany.eshop.repository.ShopRepository;
import com.mycompany.eshop.service.ShopService;
import com.mycompany.eshop.service.mapper.ShopMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class ShopServiceImpl implements ShopService {

    private final ShopRepository shopRepository;
    private final ShopMapper shopMapper;

    ShopServiceImpl(ShopRepository shopRepository, ShopMapper shopMapper) {
        this.shopRepository = shopRepository;
        this.shopMapper = shopMapper;
    }

    @Override
    public List<ShopDetailsDTO> getAllShops() {
        return this.shopRepository.findAll().stream().map(shopMapper::toDetailsDto).collect(Collectors.toList());
    }

    @Override
    public List<ShopCodeDTO> getShopCodes() {
        return this.shopRepository.findAllShopCodes();
    }
}
